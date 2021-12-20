From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] allow extra args to be passed to mkExt4Fs
Date: Mon, 20 Dec 2021 20:21:58 +0000
Message-ID: <151408.rc772645730@nixpkgs.nixlore.dev>
In-Reply-To: <151408.patch.3cac7e52af50@nixpkgs.nixlore.dev>
References: <151408@nixpkgs.nixlore.dev> <151408.patch.3cac7e52af50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151408#discussion_r772645730
X-GitHub-Login: lovesegfault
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

Why?
