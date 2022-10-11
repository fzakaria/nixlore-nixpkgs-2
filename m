From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Documentation & Warnings
Date: Tue, 11 Oct 2022 21:52:06 +0000
Message-ID: <195497.rc992807951@nixpkgs.nixlore.dev>
In-Reply-To: <195497.patch.78155df21dbd@nixpkgs.nixlore.dev>
References: <195497@nixpkgs.nixlore.dev> <195497.patch.78155df21dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195497#discussion_r992807951
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -592,6 +592,26 @@ in {
> [...]
> +            users+=("$user")
> +          fi
> +        done </etc/shadow
> +
> +        if (( "''${#users[@]}" )); then
> +          echo "
> +        WARNING: The following user accounts rely on password hashes that will
> +        removed in NixOS 23.05. They should be renewed as soon as possible.";

Can't the semicolon be dropped here since the following command is on its own line?
