From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoTarball: make it work with sandbox
Date: Mon, 10 Jan 2022 20:03:04 +0000
Message-ID: <154030.c1009295290@nixpkgs.nixlore.dev>
In-Reply-To: <154030@nixpkgs.nixlore.dev>
References: <154030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154030#issuecomment-1009295290
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package that is being used in Nix based Nix builds (which you should really upgrade to after having bootstrapped Nix on your distribution) is pkgs.busybox-sandbox-shell. It'll remove all those bashisms and extra features that it shouldn't have.

Aaah, now that you mention it, I think this is the difference! On the system that works I `curl | sh`'d the Nix installer, on the one that doesn’t work I am using the distribution `nix` package. And using just `nix` from the Nix store doesn’t help because it’s `nix-daemon` that builds it, but when I use `nix-daemon` from the Nix store, it does work. Thanks! Never mind this pull request then.
