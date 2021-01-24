From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 24 Jan 2021 04:37:39 +0000
Message-ID: <100066.rc563236403@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r563236403
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -1,68 +1,192 @@
> [...]
> +, valgrind
>  , with3d ? true
>  , withI18n ? true
> +, srcs ? { }
>  }:
>  
> -assert ngspiceSupport -> libngspice != null;
> +# The `srcs` parameter can be used to override the kicad source code

having never used overlays, i did not write this package with them in mind
my original intent was for the versions.nix being the single reference for all version info
i don't entirely get your changes, that's ok (but because of that i'd like you to be added to meta.maintainers)

but would it not be simpler to just provide kicad with a different versions.nix (with which i mean the nix content of that file) (or for example a way to merge updates to it so one does not have to provide a full replacement)?

right now i'm assuming that's not possible
or that i am missing a benefit to this more complicated approach
