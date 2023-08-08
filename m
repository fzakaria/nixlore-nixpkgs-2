From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add maxConcurrentRenewals option
Date: Tue, 08 Aug 2023 10:54:43 +0000
Message-ID: <246665.r1567033853@nixpkgs.nixlore.dev>
In-Reply-To: <246665@nixpkgs.nixlore.dev>
References: <246665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246665#pullrequestreview-1567033853
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good work, I've tested this is in our setup as well, also subjecting it to failures with non-existing domains somewhere within the ordering chain.

When it comes to the implementation complexity in the module, I see both as similarly complex. The hard thing to understand is the creation of inter-service relationships from Nix code. In the case of the `flock` solution, the management of lock files blows up the code additionally, but IMHO does not include much complexity or moving parts.
I could probably live with this solution as well and will put together a discussion in the related issue #232505.

> An obvious difference here is that After dependencies only apply if/when the services are queued at the same time. This is only true during configuration activation, as they would otherwise be randomly scheduled by our timer service which should naturally disperse the renewals over the configured periods of time.

While being able to give concurrency limit guarantees under *all* service activation conditions would be preferrable, I guess I can live with the timer activation case as we spread them out over 24 hours by default. That leaves room for plenty certificates to stochastically run far apart enough from each other to not cause any issues.
One case where the concurrency limits are not met as well is when manually starting the `acme-<domain>.service`s or `acme-finished*.target`, as long as they've been successfully activated once. I've observed more concurrent `lego` processes running than the configured limit.
In this case, we can of course discuss whether this is some deliberately-shooting-yourself-in-the-foot which does not need to be covered, bit we at least better be aware of this.

> I also didn't scope in the selfsigned service since I feel the ConditionPathExists does a sufficient job to prevent any unwanted system load unless you add a crazy amount of brand-new certs in a single activation.

If we want to go forward with your approach, I kindly ask you to also add the same after constraining to th selfsigned service. Just *because* there might be cases where you do exactly that, and I do not see any significant reason for not applying the limits to that service when you already have the infrastructure in place anyways, you could extract the pairing mechanism into a more generic function taking a set of whatever services as an argument.
Actually, with *declarative system configuration* I find it more likely that all certificates are added and initialised at once, compared to imperative system administration processes where you might be iterating the process in stages. A common workflow can be putting together a configuration in a staging environment and refining it, until finally deploying it as a fresh system to a production environment – where the full, possibly long list of certs has to be initialised at once.
