From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: re-order VK_ICD files
Date: Wed, 21 Jul 2021 23:24:22 +0000
Message-ID: <130984.rc674407841@nixpkgs.nixlore.dev>
In-Reply-To: <130984.patch.81f608557d87@nixpkgs.nixlore.dev>
References: <130984@nixpkgs.nixlore.dev> <130984.patch.81f608557d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130984#discussion_r674407841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -282,7 +282,24 @@ in buildFHSUserEnv rec {
> [...]
> +      intel
> +      lvp
> +    )
> +
> +    export VK_ICD_FILENAMES=
> +    for prefix in "''${vk_prefixes[@]}"; do
> +      for icd_filename in "$prefix"_icd.{x86_64,i686}.json; do
> +        icd_filepath=/usr/share/vulkan/icd.d/''${arch_icd}

```suggestion
        icd_filepath=/usr/share/vulkan/icd.d/$arch_icd
```
