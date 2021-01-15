From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: enable XZ compress filter
Date: Fri, 15 Jan 2021 14:06:28 +0000
Message-ID: <108932.rc558328153@nixpkgs.nixlore.dev>
In-Reply-To: <108932.rc557729649@nixpkgs.nixlore.dev>
References: <108932@nixpkgs.nixlore.dev> <108932.rc557729649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108932#discussion_r558328153
X-GitHub-Login: Atemu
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

I just realised that it would be trivial to make this optional anyways, I'll do that later.
