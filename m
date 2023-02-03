From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Fri, 03 Feb 2023 21:09:33 +0000
Message-ID: <176828.rc1096286338@nixpkgs.nixlore.dev>
In-Reply-To: <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1096286338
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -212,13 +227,28 @@ let
> [...]
> +            if [ $cs_status -ne 0 ]; then
> +              echo "Key File ${dev.keyFile} failed!"
> +              if ! try_empty_passphrase; then
> +                ${if dev.fallbackToPassword then "echo" else "die"} "${dev.keyFile} is unavailable"
> +                echo " - failing back to interactive password prompt"
> +                do_open_passphrase
> +              fi
> +            fi

Why are you adding a password check when the key file fails? Before this change, `fallbackToPassword` only did anything if the key file was completely missing. If the file was present but wrong, the device failed and `open_normally` returned non-zero immediately.
