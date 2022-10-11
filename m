From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Documentation & Warnings
Date: Tue, 11 Oct 2022 10:11:16 +0000
Message-ID: <195497.rc992126282@nixpkgs.nixlore.dev>
In-Reply-To: <195497.patch.78155df21dbd@nixpkgs.nixlore.dev>
References: <195497@nixpkgs.nixlore.dev> <195497.patch.78155df21dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195497#discussion_r992126282
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -592,6 +592,26 @@ in {
> [...]
> +          fi
> +        done </etc/shadow
> +
> +        if [[ -n "''${users[@]}" ]]; then
> +          echo "
> +        WARNING: The following user accounts rely on password hashes that will
> +        removed in NixOS 23.05. They should be renewed as soon as possible.";
> +          printf ' - %s\n' ''${users[@]}

Same reason.
```suggestion
          printf ' - %s\n' "''${users[@]}"
```
