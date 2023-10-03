From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Tue, 03 Oct 2023 18:35:15 +0000
Message-ID: <256638.rc1344554529@nixpkgs.nixlore.dev>
In-Reply-To: <256638.patch.ac41784783be@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.patch.ac41784783be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1344554529
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -12,31 +12,20 @@
> [...]
>  , fuse3
>  , cargo
>  , rustc
> -, coreutils
>  , rustPlatform
>  , makeWrapper
>  , fuseSupport ? false
> +, version ? lib.importJSON ./version.json

How does one generate this file? without having automation i.e. `passthru.updateScript` in place its better to use put versions in json. It will break tools like nix-update and ryantm bot.
