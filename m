From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] phpExtensions: little cleanup
Date: Sun, 13 Nov 2022 09:09:51 +0000
Message-ID: <198037.rc1020867596@nixpkgs.nixlore.dev>
In-Reply-To: <198037.patch.c276f24e2922@nixpkgs.nixlore.dev>
References: <198037@nixpkgs.nixlore.dev> <198037.patch.c276f24e2922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198037#discussion_r1020867596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pinba/default.nix b/pkgs/development/php-packages/pinba/default.nix
> @@ -1,13 +1,13 @@
> [...]
>    pname = "pinba";
>    version = "1.1.2";
>  
>    src = fetchFromGitHub {
>      owner = "tony2001";
>      repo = "pinba_extension";
> -    rev = "RELEASE_1_1_2";
> +    rev = "RELEASE_${lib.replaceString ["."] ["_"] version}";

```suggestion
    rev = "RELEASE_${lib.replaceStrings ["."] ["_"] version}";
```
