From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Thu, 18 May 2023 09:49:21 +0000
Message-ID: <186484.rc1197624698@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.290a330f36ab@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.290a330f36ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1197624698
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/default.nix b/pkgs/os-specific/serenity/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  serenity-headers = callPackage ./headers.nix { inherit src version; };
> +
> +  mkLibrary = pname: deps:
> +    stdenvNoCC.mkDerivation {
> +      inherit pname version;
> +
> +      # FIXME: rpath is not rewritten to use dependency derivations
> +      buildInputs = builtins.attrValues deps;

This is supposed to drop direct references to `serenity-rootfs` and replace them with dependencies defined in  `libraries.nix`. I've tried combinations of `patchelf` and `autoPatchelfHook` but without success
