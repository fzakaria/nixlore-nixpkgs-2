From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Documentation & Warnings
Date: Tue, 11 Oct 2022 13:19:38 +0000
Message-ID: <195497.rc992317581@nixpkgs.nixlore.dev>
In-Reply-To: <195497.rc992123414@nixpkgs.nixlore.dev>
References: <195497@nixpkgs.nixlore.dev> <195497.rc992123414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195497#discussion_r992317581
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -592,6 +592,26 @@ in {
> [...]
> +        users=()
> +        while IFS=: read -r user hash tail; do
> +          if [[ "$hash" != '!' && ! "$hash" =~ ^\$(y|gy|7|2b|2y|2a|6)\$ ]]; then
> +            users+=("$user")
> +          fi
> +        done </etc/shadow
> +
> +        if [[ -n "''${users[@]}" ]]; then

Apparently just `(( "${#users[@]}" ))` is sufficient as a condition.
