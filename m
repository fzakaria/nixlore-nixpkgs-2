From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Sat, 04 Feb 2023 21:23:15 +0000
Message-ID: <214011.rc1096587912@nixpkgs.nixlore.dev>
In-Reply-To: <214011.rc1096387958@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev> <214011.rc1096387958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#discussion_r1096587912
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -4,8 +4,11 @@
>  , fetchpatch
>  , openssl
>  , libsamplerate
> +, python

Come to think, if you make this `python3` (python 2 is dead) and enable python support by default, `pkgs.pjsip` and `python3Packages.pjsua2` will share the same derivation. `pkgs.pjsip` _shouldn't_ be bloated by the python bindings as that should all end up in the `py` output which won't be depended on by packages that don't need it.
