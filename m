From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Mon, 23 Jan 2023 18:50:15 +0000
Message-ID: <208623.rc1084424955@nixpkgs.nixlore.dev>
In-Reply-To: <208623.rc1083558001@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.rc1083558001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1084424955
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,25 +1,66 @@
> [...]
> +, sqliteSupport ? true
> +}:
>  
> -gitea.overrideAttrs (old: rec {
> +buildGoPackage rec {
>    pname = "forgejo";
> -  version = "1.18.0-rc1-1";
> +  version = "1.18.2-0";

Hm... This is correct version:
```
./result/bin/gitea --version
Gitea version 1.18.2-0 built with go1.19.4 : pam, sqlite, sqlite_unlock_notify
```
