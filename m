From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 14:05:47 +0000
Message-ID: <112477.rc602723338@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602145574@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602723338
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

BEAM crash dumps? NNo, I do not have any experience with recent versions of them, though back in OTP 16 they were basically roughly structured text files which contained a representation of the heap, stack and process dictionary of each and every process active at the time of the dump. As well as some process metadata.
