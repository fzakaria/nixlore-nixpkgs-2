From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix 6.4-rc1 build
Date: Mon, 08 May 2023 20:15:16 +0000
Message-ID: <230744.rc1187854927@nixpkgs.nixlore.dev>
In-Reply-To: <230744.patch.f5252cb7e09c@nixpkgs.nixlore.dev>
References: <230744@nixpkgs.nixlore.dev> <230744.patch.f5252cb7e09c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230744#discussion_r1187854927
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -314,8 +314,8 @@ let
>        DRM_AMD_DC_DCN2_0 = whenBetween "5.3" "5.6" yes;
>        DRM_AMD_DC_DCN2_1 = whenBetween "5.4" "5.6" yes;
>        DRM_AMD_DC_DCN3_0 = whenBetween "5.9" "5.11" yes;
> -      DRM_AMD_DC_DCN = whenAtLeast "5.11" yes;
> -      DRM_AMD_DC_HDCP = whenAtLeast "5.5" yes;
> +      DRM_AMD_DC_DCN = whenBetween "5.11" "6.3" yes;
> +      DRM_AMD_DC_HDCP = whenBetween "5.11" "6.3" yes;

Just seconding what @RaitoBezarius said and making sure it doesn't get missed.  If the lower bound change here isn't a mistake, it should be documented in the commit message.
