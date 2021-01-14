From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: enable XZ compress filter
Date: Thu, 14 Jan 2021 22:07:21 +0000
Message-ID: <108932.rc557729649@nixpkgs.nixlore.dev>
In-Reply-To: <108932.patch.2fcab516c4ca@nixpkgs.nixlore.dev>
References: <108932@nixpkgs.nixlore.dev> <108932.patch.2fcab516c4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108932#discussion_r557729649
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -425,7 +425,8 @@ in
>      };
>  
>      isoImage.squashfsCompression = mkOption {
> -      default = "xz -Xdict-size 100%";
> +      # FIXME make Xbcj targetSystem dependent once we ship ISOs that contain non-x86 code
> +      default = "xz -Xdict-size 100% -Xbcj x86";

Should we add an assertion that this is x86 to make the failure more obvious?
