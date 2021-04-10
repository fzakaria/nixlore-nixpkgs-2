From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/spacenavd: run as user service
Date: Sat, 10 Apr 2021 09:34:23 +0000
Message-ID: <118617.c817108021@nixpkgs.nixlore.dev>
In-Reply-To: <118617@nixpkgs.nixlore.dev>
References: <118617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118617#issuecomment-817108021
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried running freecad and it works fine with the system-wide daemon.

> Huuh, yeah, this won't work editing files in the nix store, and running as setuid root isn't even required on user services.

@flokli The `/etc/spnavrc` file is not in the nix store, it's a regular file in `/etc` and can be modified by root.  Configuring the daemon "works" at the moment, but you need to run `sudo spnavcfg`.

>  I could of course also patch spnavcfg accordingly. What do you think?

If we're already patching spacenavd and co., then I think we should really do this.  I don't have a strong opinion about whether the daemon should be a user service or not, but I'd really like to run spnavcfg without sudo.
