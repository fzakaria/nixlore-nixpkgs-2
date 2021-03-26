From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Mar 2021 13:42:08 +0000
Message-ID: <112477.rc602303009@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602145574@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602303009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,92 @@
> [...]
> +, ...
> +}@attrs:
> +let
> +  overridable = builtins.removeAttrs attrs [ "compileFlags" ];
> +
> +in
> +stdenv.mkDerivation (overridable // {
> +  dontStrip = true;

> I don't have any experience with how much stripping reduces binary size.

Depending on the library it can be nothing to a few 100MBs. For example the java so's decreased by 100MB when stripping. 

Stripping is required for nixpkgs for normal builds unless the binary breaks.
