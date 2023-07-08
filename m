From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix embedart with imagick 7.1.1-12
Date: Sat, 08 Jul 2023 22:27:30 +0000
Message-ID: <241718.rc1257381284@nixpkgs.nixlore.dev>
In-Reply-To: <241718.patch.d0a98a0fc2a9@nixpkgs.nixlore.dev>
References: <241718@nixpkgs.nixlore.dev> <241718.patch.d0a98a0fc2a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241718#discussion_r1257381284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -26,18 +27,34 @@ lib.makeExtensible (self: {
>        rev = "v${version}";
>        hash = "sha256-fT+rCJJQR7bdfAcmeFRaknmh4ZOP4RCx8MXpq7/D8tM=";
>      };
> +    extraPatches = [
> +      # Bash completion fix for Nix
> +      ./patches/bash-completion-always-print.patch
> +      (fetchpatch {
> +        # Fix unidecode>=1.3.5 compat

```suggestion
      # Fix unidecode>=1.3.5 compat
      (fetchpatch {
```
