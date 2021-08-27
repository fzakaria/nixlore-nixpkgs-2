From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: update, add tests; hxcpp: build static executables
Date: Fri, 27 Aug 2021 20:06:51 +0000
Message-ID: <135894.rc697691465@nixpkgs.nixlore.dev>
In-Reply-To: <135894.patch.bc573f7db5cb@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev> <135894.patch.bc573f7db5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894#discussion_r697691465
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -65,7 +65,7 @@ let
>          # make wrappers which provide a temporary HAXELIB_PATH with symlinks to multiple repositories HAXELIB_PATH may point to
>          for name in haxe haxelib; do
>          cat > $out/bin/$name <<EOF
> -        #!{bash}/bin/bash
> +        #!bash

it is expanded to `#!${bash}/bin/bash` on `fixupPhase`
anyway `#!{bash}/bin/bash` is wrong
