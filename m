From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Mon, 15 Mar 2021 11:40:45 +0000
Message-ID: <107038.rc594263527@nixpkgs.nixlore.dev>
In-Reply-To: <107038.rc591911485@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev> <107038.rc591911485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#discussion_r594263527
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -277,38 +277,40 @@ let
> [...]
> -
> -        if [ $? == 0 ]; then
> -            echo -ne "$new_salt\n$new_iterations" > /crypt-storage${yubikey.storage.path}
> -        else
> -            echo "Warning: Could not update LUKS key, current challenge persists!"
> -        fi
> -
>          rm -f /crypt-ramfs/new_key

No, because it is also mounted if `yubikey.renewKey` is false.
