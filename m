From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Sun, 06 Aug 2023 04:34:32 +0000
Message-ID: <194908.rc1285151046@nixpkgs.nixlore.dev>
In-Reply-To: <194908.rc1285112665@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.rc1285112665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1285151046
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
> @@ -56,29 +56,36 @@ in writeScript "update-${pname}" ''
> [...]
> +                 sed "s/Firefox /Firefox%20/" | \
>                   tr " " ":"`; do
>        # create an entry for every locale
>        cat >> $tmpfile <<EOF
> -      { url = "$url$version/`echo $line | cut -d":" -f3`";
> -        locale = "`echo $line | cut -d":" -f3 | sed "s/$arch\///" | sed "s/\/.*//"`";
> +      { url = "$url$version/`echo "$line" | cut -d":" -f3`";
> +        locale = "`echo "$line" | cut -d":" -f3 | sed "s/$arch\///" | sed "s/\/.*//"`";

Fixed :+1:
