From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Mon, 22 May 2023 15:33:22 +0000
Message-ID: <232505.c1557436371@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1557436371
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your thoughts on this so far. While I still have some concerns about resource limits not being a sufficient counter measure – I'll lay them out below – I will build a prototype with resource limits before pursuing the lock strategy any further. Managing limited resources on a sommon slice level sounds like an approach worth investigating.

@m1cr0man 
> I feel this is more of a feature right now than a bug. Other than system load, there's no reason it can't run all these renewals at once after the first (infact allowing concurrent runs is the primary reason for that account target).

On the one hand, when we look at how new certificates are generated after a system switch, it is a feature indeed: if everything goes well and there are enough resources, the new certificates are available as quick as possible after activating the new config and thus the generator service units are not artificially throttled.
But it's not that we (read: the NixOS ACME module) do not care about concurrency issues at all: The renewal timer runs are spread out uniformly at random over time to actually avoid or limit concurrent renewal ones. This would'nt be implemented like this if we ignored the issue of concurrency.
On the other hand, right now we have a more or less linear growth of required resources for the number of certificates we generate at switch time. And in contrast to other concurrency requirements, like wanting to run multiple database services on the same machine instead of one, this is not strictly necessary, as the generation jobs could be serialised without such a high peak load. I'd even go so far to say that having a module design that does *not* become brittle when a high peak load requirement cannot be fulfilled is an equally important feature as well.

Also note there is a [rate limit on Letsencrypt's side](https://letsencrypt.org/docs/rate-limits/):
> the “new-nonce”, “new-account”, “new-order”, and “revoke-cert” endpoints on the API have an Overall Requests limit of 20 per second.

So generating significantly more than 20 certs at the same time might make parts of them fail.


@emilazy 
> by using the [systemd resource control settings](https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html) to limit the CPU weight and/or quota assigned to the certificate generation so that they will yield CPU to other processes on the system without being manually serialized

You two have been mainly talking about CPU constraints. But as you can see below, CPU is not the only contended resource affected by concurrent lego runs. And while with weights there is indeed a *yield* mechanism for CPU contention, there isn't one for memory. There I'd need to impose hard limits.

![grafana resource dashboard](https://github.com/NixOS/nixpkgs/assets/104593071/61802508-c1ff-47bd-9540-bd4911147e98)

My **main concern with the resource limit approach** is how the individual lego **processes can deal with being CPU-throttled or denied more requested memory**. Will some of them just crash? Killed by the OOM? Run into timeouts on the ACME registry side? In all of these cases, at least some of the certificates won't be generated successfully. I'd prefer a throttled, but successful generation of certs over that any time.

Also, which resources do we need to limit and to *which defaults*?

- CPU:
  - `StartupCPUWeight` for the slice is the most convenient due to its dynamic yield behaviour, but is it sufficient?
  - `CPUQuota` can be given in `%`, but is still depending on the number of cores. 100% is a full core. Which default value is tolerable both for all machines, no matter single- or multi-core?
- memory:
  - exceeding `MemoryHigh` throttles the particular process(es), but they can still allocate more memory, just much slower. Does this cause timeouts?
  - exceeding `MemoryMax` invokes the OOM killer, causing cert generation to fail
  - again, which percentage of memory is an acceptable default for all kinds of machines?
- IO limits/ network limits are hopefully not required

If you have any good experience in resource-limiting services, feel free to point out where my concerns are unfounded.
