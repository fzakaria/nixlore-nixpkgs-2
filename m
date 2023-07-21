From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: limit concurrent certificate generations
Date: Fri, 21 Jul 2023 11:56:34 +0000
Message-ID: <244511.c1645466138@nixpkgs.nixlore.dev>
In-Reply-To: <244511@nixpkgs.nixlore.dev>
References: <244511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244511#issuecomment-1645466138
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @m1cr0man It would be neat to have this ready for inclusion into 23.11, but if you'd like to explore the usage of `After=` chaining feel free to do so. If my code for assigning concurrency groups is useful for this, even better. I just had to decide on an approach and chose the locking one, assuming it to be rather robust. I don't know how well service execution continues when a previous `After=` stage fails.

Agreed this should be in the next release in some form. I definitely think there's an opportunity to reuse what you've built! I'll definitely iterate from your work than start from scratch.

Wrt how After= handles failures - the answer is that it doesn't cause subsequent services to fail. After is a weak dependency unlike requires, and this is explained in a few more words in the [Systemd docs](https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Before=) . It's also worth noting that, unlike Wants or Requires, After will not cause the listed services to start if not already scheduled.

> Regarding locking of the selfsign services, I honestly did not make any profiling measurements so far on how resource intensive these services are. 

Ah okay, well I can say that the self signed service is going to be a much lighter system load than the renewal service and actually won't cause a linear increase of load, thanks to the use of [ConditionPathExists in its unit config](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix#L240) 🙂 as a result you'll see that its execution is skipped if any cert file exists already for a domain. If you are adding N certs to your config daily, then you are only actually running N instances of the selfsigned service at those times.

Where possible, we've tried to use systemd to solve problems for the Acme module wherever possible. It's less work for us to maintain than extra bash and generally results in a cleaner solution. That's why I'm keen on using After= rather than flock - but of course only if it works. I'll give it a shot tonight and see what happens.
