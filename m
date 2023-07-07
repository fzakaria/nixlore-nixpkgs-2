From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db: make patches and autoreconfHook unconditional
Date: Fri, 07 Jul 2023 13:24:45 +0000
Message-ID: <242060.rc1255820249@nixpkgs.nixlore.dev>
In-Reply-To: <242060.patch.a76023f25608@nixpkgs.nixlore.dev>
References: <242060@nixpkgs.nixlore.dev> <242060.patch.a76023f25608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242060#discussion_r1255820249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/db-4.8.nix b/pkgs/development/libraries/db/db-4.8.nix
> @@ -3,8 +3,7 @@
>  import ./generic.nix (args // {
>    version = "4.8.30";
>    sha256 = "0ampbl2f0hb1nix195kz1syrqqxpmvnvnfvphambj7xjrl3iljg0";
> -  extraPatches = [ ./clang-4.8.patch ./CVE-2017-10140-4.8-cwd-db_config.patch ]
> -    ++ lib.optionals stdenv.isDarwin [ ./darwin-mutexes-4.8.patch ];
> +  extraPatches = [ ./clang-4.8.patch ./CVE-2017-10140-4.8-cwd-db_config.patch ./darwin-mutexes-4.8.patch ];

```suggestion
  extraPatches = [
    ./clang-4.8.patch
    ./CVE-2017-10140-4.8-cwd-db_config.patch
    ./darwin-mutexes-4.8.patch
  ];
```
to make diffs easier if those ever change
