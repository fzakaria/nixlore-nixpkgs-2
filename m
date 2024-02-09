From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Fri, 09 Feb 2024 16:04:35 +0000
Message-ID: <198728.rc1484520578@nixpkgs.nixlore.dev>
In-Reply-To: <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.patch.0fd9962b3991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1484520578
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh b/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh
> @@ -51,36 +51,42 @@ addEntry() {
> [...]
>  
>      if test $(readlink -f "$path") = "$default"; then
> -      cp "$kernel" /boot/nixos-kernel
> -      cp "$initrd" /boot/nixos-initrd
> -      cp "$(readlink -f "$path/init")" /boot/nixos-init
> -
> -      mkdir -p /boot/default
> -      # ln -sfT: overrides target even if it exists.

Keep comment? It was useful for me. 😄
