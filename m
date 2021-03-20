From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Sat, 20 Mar 2021 00:31:20 +0000
Message-ID: <116953.rc598034685@nixpkgs.nixlore.dev>
In-Reply-To: <116953.rc597957557@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.rc597957557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r598034685
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/extlib/1.7.8.nix b/pkgs/development/ocaml-modules/extlib/1.7.8.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ ocaml findlib cppo ];
> +
> +  createFindlibDestdir = true;
> +
> +  dontConfigure = true;      # Skip configure
> +  # De facto, option minimal=1 seems to be the default.  See the README.
> +  buildPhase     = "make ${if minimal then "minimal=1" else ""} build";
> +  installPhase   = "make ${if minimal then "minimal=1" else ""} install";

Probably not worth it refactoring this as 1.7.8 is only meant as a temporary thing in nixpkgs to update haxe. I promise I'll refactor the normal extlib expression when 1.7.9 comes around and this can be finally deleted :)
