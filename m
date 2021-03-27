From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 09:47:59 +0000
Message-ID: <112477.rc602697704@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602145574@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602697704
X-GitHub-Login: NobbZ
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

In any BEAM related release form, there is no need to do stripping.

BEAM modules can't/shouldn't be stripped after the fact, as that would invalidate their checksum if not done correctly, instead they should be compiled with appropriate settings before hand. At least `mix` would not include debug symbols by default in a production release.

Also the only ELF binaries and libraries that would get included and that could regular `strip` handle are exactly those from the buildtime (they are *copied*).

Either these are already stripped or they are passed in in their unstripped version on the packagers behalf. We should not override the packagers decission with an explicit flag that the packager needs to override to keep the explicitely activated debug symbols of the runtime.
