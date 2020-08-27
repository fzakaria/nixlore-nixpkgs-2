From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make pkgsStatic set "static" argument to true
Date: Thu, 27 Aug 2020 14:39:14 +0000
Message-ID: <96223.rc478470075@nixpkgs.nixlore.dev>
In-Reply-To: <96223.patch.55195119d529@nixpkgs.nixlore.dev>
References: <96223@nixpkgs.nixlore.dev> <96223.patch.55195119d529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96223#discussion_r478470075
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -76,6 +76,7 @@ rec {
>           # uname -r
>           release = null;
>        };
> +      isStatic = false;

It is good to set a default here, but let's make it a bit more nuanced, based on https://github.com/NixOS/nixpkgs/blob/ab247348cbce60cf2c6b8a4a3ce70e25528265c0/pkgs/stdenv/cross/default.nix#L41
```suggestion
      isStatic = final.isWasm || final.isRedox;
```
