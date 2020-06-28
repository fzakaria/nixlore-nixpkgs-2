From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add pinentry to systemPackages
Date: Sun, 28 Jun 2020 13:50:23 +0000
Message-ID: <90214.c650762285@nixpkgs.nixlore.dev>
In-Reply-To: <90214@nixpkgs.nixlore.dev>
References: <90214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90214#issuecomment-650762285
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet tried out, but I could imagine the following might work in more environments and usecases:

 - removing the `--pinentry-program` argument in `gpg-agent.service`
 - allow the co-existence of multiple pinentries (by removing the `bin/pinentry` -> `bin/pinentry-${flavourName}` symlink in each output)
 - provide a `pinentry` symlink in `$PATH` pointing to the selected flavour via `environment.systemPackages`
 - provide the selected `pinentry.${flavour}` package in `environment.systemPackages`

That way, it should again become possible to configure the pinentry program via `gpg-agent.conf`, it shouldn't depend on the [socket-activated `gpg-agent.{socket,service}`](https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-592255299) anymore (so gpg could spin up gpg-agent by itself, if it wants to).

It might also fix some nix-on-non-NixOS usecases, once changes have trickled into the home-manager module.

I'll try things out and will send a PR.
