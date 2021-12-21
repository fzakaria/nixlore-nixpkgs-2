From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honor `sdImage.compressImage` also in the build process
Date: Tue, 21 Dec 2021 20:51:13 +0000
Message-ID: <151633.rc773435968@nixpkgs.nixlore.dev>
In-Reply-To: <151633.patch.121e2f7e1554@nixpkgs.nixlore.dev>
References: <151633@nixpkgs.nixlore.dev> <151633.patch.121e2f7e1554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151633#discussion_r773435968
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -78,6 +78,15 @@ pkgs.stdenv.mkDerivation {
> [...]
> +      resize2fs -M $img
> +
> +      # Add 16 MebiByte to the current_size
> +      new_size=$(dumpe2fs -h $img | awk -F: \
> +        '/Block count/{count=$2} /Block size/{size=$2} END{print (count*size+16*2**20)/size}')
> +
> +      resize2fs $img $new_size
> +

Why is this suddenly needed?
