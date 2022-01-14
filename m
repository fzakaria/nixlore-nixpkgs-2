From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extlinux-conf-builder: specialisations entries
Date: Fri, 14 Jan 2022 08:04:55 +0000
Message-ID: <154952.rc784633801@nixpkgs.nixlore.dev>
In-Reply-To: <154952.rc784464143@nixpkgs.nixlore.dev>
References: <154952@nixpkgs.nixlore.dev> <154952.rc784464143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154952#discussion_r784633801
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -141,7 +141,13 @@ if [ "$numGenerations" -gt 0 ]; then
>              | sort -n -r \
>              | head -n $numGenerations); do
>          link=/nix/var/nix/profiles/system-$generation-link
> -        addEntry $link $generation
> +        addEntry $link "${generation}-default"
> +        for specialisation in $(

you're safe anyway (for now) because the specialisation builders fail when given specialisation names with spaces in them. :confused:
