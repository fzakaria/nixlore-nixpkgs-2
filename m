From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Sun, 15 Jan 2023 19:23:15 +0000
Message-ID: <176828.rc1070671032@nixpkgs.nixlore.dev>
In-Reply-To: <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1070671032
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -207,19 +207,47 @@ let
> [...]
> +            '' else ''
> +                 ${if dev.fallbackToPassword then ''
> +                      echo "${dev.keyFile} is unavailable"
> +                      echo " - falling back to interactive password prompt"
> +                      do_open_passphrase
> +                 '' else "die"}
> +            ''}
> +        fi

I'm not entirely sure this block correctly handles the case where the user just wants to enter a password? `dev.fallbackToPassword` defaults to `false`, and in the `else` cases for those checks, you have `die` in each of them. Have you tested this PR with regular password entry?

Also, seems like a lot more echo'ing will happen basically no matter what, including messages about key files even when none is configured.

I haven't tested these questions myself, so let me know if I'm just following the code flow wrong.
