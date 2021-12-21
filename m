From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] allow extra args to be passed to mkExt4Fs
Date: Tue, 21 Dec 2021 19:58:32 +0000
Message-ID: <151408.rc773408261@nixpkgs.nixlore.dev>
In-Reply-To: <151408.rc772645730@nixpkgs.nixlore.dev>
References: <151408@nixpkgs.nixlore.dev> <151408.rc772645730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151408#discussion_r773408261
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -78,6 +78,15 @@ pkgs.stdenv.mkDerivation {
> [...]
>        # https://github.com/NixOS/nixpkgs/issues/125121 for caveats.
>  
> +      # shrink to fit
> +      resize2fs -M $img
> +
> +      # Add 16 MebiByte to the current_size
> +      new_size=$(dumpe2fs -h $img | awk -F: \
> +        '/Block count/{count=$2} /Block size/{size=$2} END{print (count*size+16*2**20)/size}')

My understanding is, that the shrinked image might not have enough space for the first boot to succeed, as some files are created during early boot __before__ expanding the partition. This ensures that the partition is resized to be 16 MebiBytes bigger than needed, thus mitigating the problem.
