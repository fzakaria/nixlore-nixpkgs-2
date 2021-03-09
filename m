From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: reduce password length to 32
Date: Tue, 09 Mar 2021 00:44:53 +0000
Message-ID: <115456.rc589855577@nixpkgs.nixlore.dev>
In-Reply-To: <115456.patch.48ae90a1590b@nixpkgs.nixlore.dev>
References: <115456@nixpkgs.nixlore.dev> <115456.patch.48ae90a1590b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115456#discussion_r589855577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -245,7 +245,7 @@ in
>          fi
> 
>          if [ -z "$CJDNS_ADMIN_PASSWORD" ]; then
> -            echo "CJDNS_ADMIN_PASSWORD=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 96)" \
> +            echo "CJDNS_ADMIN_PASSWORD=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 32)" \

Didn't you want to limit to 64?
