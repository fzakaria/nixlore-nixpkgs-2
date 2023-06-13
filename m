From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Tue, 13 Jun 2023 19:43:30 +0000
Message-ID: <232505.c1589916896@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1589916896
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the thorough research @osnyx :) The graphs are really interesting to see, and so are the failures caused by resource constraining the renewal services. Indeed it seems that resource constraining would be both insufficient and detrimental to reliability. Beyond that, the LetsEncrypt rate limits you highlighted are a real issue too, and we do tend to solve for those where possible.

> We add a `OnActiveSec=1s` to the `.timer` units. This causes the service to start 1s (+ `RandomizedDelaySec` which we already have) after the `.timer` is started.

This is promising, but wouldn't services with Wants/After dependencies on a certificate still trigger a start on activation? For example, [apache](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-servers/apache-httpd/default.nix#L777-L778) or [nginx](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-servers/nginx/default.nix#L1181-L1182).

Maybe it is sufficient for us to have a dependency on the acme-selfsigned-*.service for each cert (for each web server), and then use the timer to distribute when each one executes, but I can't work out the systemd behaviour in my head, it would need to be tested.

> The reason for the behaviour described above has been introduced in PR https://github.com/NixOS/nixpkgs/pull/106857

This gave me an idea.. Would it be reasonable for us to simply chain the certificates together with `After=`? This way, each waits for the previous one to run. Afaik systemd is smart enough to run the account-creating certificate first anyway. `After` wouldn't create cascading failures either, it would just set the ordering. The downside to this is that a configuration switch could take a ridiculous amount of time. What we would need then is a target or something which does not delay activation but does start the services.

There does come a point where the complexity of solving a problem with systemd alone is not reasonable, and I fear we're close to that here. If we do opt for a locking solution, I propose we go all-in and make it a semaphore so that some level of concurrency can remain for optimal performance.
