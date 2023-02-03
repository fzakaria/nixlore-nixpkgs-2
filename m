From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Fri, 03 Feb 2023 21:23:22 +0000
Message-ID: <176828.rc1096296322@nixpkgs.nixlore.dev>
In-Reply-To: <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1096296322
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -158,6 +158,21 @@ let
> [...]
>  
> +    try_empty_passphrase() {
> +        ${if dev.tryEmptyPassphrase then ''
> +             echo "Trying empty passphrase!"
> +             echo "" | ${csopen}
> +             cs_status=$?
> +             if [ $cs_status -eq 0 ]; then
> +                 echo "Empty passphrase succeeded"

No need for the verbosity with "Empty passphrase succeeded". Plus you can just leave `${csopen}` as the last command, and that will cause its exit code to be returned.
