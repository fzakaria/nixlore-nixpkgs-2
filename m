From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonInterpreters: don't use with pkgs
Date: Sat, 15 Oct 2022 01:37:31 +0000
Message-ID: <196052.rc996234929@nixpkgs.nixlore.dev>
In-Reply-To: <196052.patch.a45996a104c1@nixpkgs.nixlore.dev>
References: <196052@nixpkgs.nixlore.dev> <196052.patch.a45996a104c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196052#discussion_r996234929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -244,45 +242,45 @@ in {
> [...]
>        minor = "3";
>        patch = "7";
>      };
>      sha256 = "sha256-Ia4zn09QFtbKcwAwXz47VUNzg1yzw5qQQf4w5oEcgMY=";
>      pythonVersion = "3.8";
> -    db = db.override { dbmSupport = !stdenv.isDarwin; };
> -    python = python27;
> +    db = pkgs.db.override { dbmSupport = !stdenv.isDarwin; };

```suggestion
    db = db.override { dbmSupport = !stdenv.isDarwin; };
```
thats berkeley db
