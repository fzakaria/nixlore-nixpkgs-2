From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] listmonk: fix frontend build using Webpack due to OpenSSL 3.0 deprecations
Date: Sat, 24 Sep 2022 15:55:29 +0000
Message-ID: <192782.rc979266652@nixpkgs.nixlore.dev>
In-Reply-To: <192782.patch.e15a604586f4@nixpkgs.nixlore.dev>
References: <192782@nixpkgs.nixlore.dev> <192782.patch.e15a604586f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192782#discussion_r979266652
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/listmonk/frontend.nix b/pkgs/servers/mail/listmonk/frontend.nix
> @@ -18,11 +18,18 @@ yarn2nix-moretea.mkYarnPackage rec {
>    yarnLock = ./yarn.lock;
>    yarnNix = ./yarn.nix;
>  
> +  # For Node.js v17+, this is necessary.
> +  NODE_OPTIONS = "--openssl-legacy-provider";
> +
>    installPhase = ''
> +    run preInstall

```suggestion
    runHook preInstall
```
