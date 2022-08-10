From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Wed, 10 Aug 2022 06:53:44 +0000
Message-ID: <97861.c1210240796@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-1210240796
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fully working NixOS + PGP + Yubikey setup, including ssh&gpg signing forwarding.

For the ones sent here from web search: gpg setup (especially using hardware keys) involves bunch of things: ssh/gpg agents, scdaemon, pscsd daemons, each with possible bugs, and sometimes not playing well with each other.

Other than the below described issue, I know for a fact that everything around this setup works perfectly with NixOS, but (just like with any other distro) it is somewhat fragile, and it's easy to accidentally break it and then might be hard to debug it.

The only wonky thing is that that I'm unable to completely address is that unless you specify the absolute path in `~/.gnupg/gpg-agent.conf`'s `pinentry-progra <path>` (like `/run/current-system/sw/bin/pinentry-curses`) which I can't because I share this config between non-NixOS machines, the only working on NixOS `gpg-agent` instance is the one that is starter by `systemd` (in user session):
```
> ps fax | grep agent
   4892 pts/0    S+     0:00  |       \_ /nix/store/qd9jxc0q00cr7fp30y6jbbww20gj33lg-gnugrep-3.7/bin/grep --color=auto agent
   4697 ?        SLs    0:00  \_ /nix/store/0v4206fp3s7bhvphy243mq4fsw2532kf-gnupg-2.3.6/bin/gpg-agent --supervised --pinentry-program /nix/store/4x1r1bb4wf6d92kqm83cp6iaz6sww2pz-pinentry-1.2.0-curses/bin/pinentry
```
As you can see - it works because it has the `--pinentry-program` provided so it can find `pinentry`.

If anything stops/kills this `gpg-agent`, any `gpg` invocation will start a new one, without that `--pinentry-program` argument and this agent will no longer be able to locate the pinentry binary to use. To fix it - kill that instance and run `systemctl --user restart gpg-agent.service` to use the systemd-provided version again.

My ssh forwarding setup needs to delete/override some sockets, and thus I have to keep fixing this after each time I connected via ssh with my NixOS desktop.
