From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Use php74 for the phpfpm pool
Date: Wed, 08 Dec 2021 15:54:32 +0000
Message-ID: <149624.rc764995326@nixpkgs.nixlore.dev>
In-Reply-To: <149624.patch.1681c0b49ead@nixpkgs.nixlore.dev>
References: <149624@nixpkgs.nixlore.dev> <149624.patch.1681c0b49ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149624#discussion_r764995326
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -308,6 +308,7 @@ in
>          inherit user;
>          group = webserver.group;
>  
> +        phpPackage = pkgs.php74;

```suggestion
        phpPackage = pkgs.php74;
        # Not yet compatible with php 8 https://www.dokuwiki.org/requirements
        # https://github.com/splitbrain/dokuwiki/issues/3545
```
