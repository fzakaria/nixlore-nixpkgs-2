From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: re-order VK_ICD files
Date: Thu, 22 Jul 2021 18:13:20 +0000
Message-ID: <130984.rc675056479@nixpkgs.nixlore.dev>
In-Reply-To: <130984.rc674407702@nixpkgs.nixlore.dev>
References: <130984@nixpkgs.nixlore.dev> <130984.rc674407702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130984#discussion_r675056479
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -282,7 +282,24 @@ in buildFHSUserEnv rec {
> [...]
> +        icd_filepath=/usr/share/vulkan/icd.d/''${arch_icd}
> +        if [ -e "$icd_filepath" ]; then
> +          export VK_ICD_FILENAMES=''${VK_ICD_FILENAMES}''${VK_ICD_FILENAMES:+:}"$icd_filepath"
> +        fi
> +      done
> +    done
> +
>    '' + extraProfile;

applied
