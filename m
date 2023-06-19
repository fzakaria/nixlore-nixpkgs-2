From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Mon, 19 Jun 2023 23:53:45 +0000
Message-ID: <232505.c1597884444@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1597884444
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your ideas so far. The approach of @arianvp is definitely an interesting and possible way of approaching this. One concern though is that the `RandomizedDelaySec` are distributed within an interval of 24 hours. Given that this overload phenomenon mostly appears at initial generation of certificates, having to wait several hours *after* the configuration switch might not be an UX impact we want to accept.

The `After=` chaining idea of @m1cr0man also has its perks and might even be favourable over a mutex-locking approach with paralellism of max. 1. Because when leaving the ordering and execution of jobs to systemd, each individual renewal service only runs when it is actually free to run. With lockin *inside the start script* of each service, we face the danger of running into startupt timeouts as even services not holding the lock and thus waiting already count as active from systemd's perspective.

Nonetheless my next attempts will still focus on locking – but with a paralellism > 1. The improved overall runtime and configuration switch time of parallel runs hopefully outweighs the possibility of service timeouts. For complexity reasons I'll probably won't implement real semaphors, but instead will use multiple mutex locks and a static assignment of services to these locks.
You can await my PR on this.
