From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] phpExtensions: little cleanup
Date: Wed, 09 Nov 2022 14:50:57 +0000
Message-ID: <198037.rc1018040300@nixpkgs.nixlore.dev>
In-Reply-To: <198037.patch.c276f24e2922@nixpkgs.nixlore.dev>
References: <198037@nixpkgs.nixlore.dev> <198037.patch.c276f24e2922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198037#discussion_r1018040300
X-GitHub-Login: etu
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

```
error: attribute 'replaceString' missing

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/development/php-packages/pinba/default.nix:10:22:

            9|     repo = "pinba_extension";
           10|     rev = "RELEASE_${lib.replaceString ["."] ["_"] version}";
             |                      ^
           11|     sha256 = "0wqcqq6sb51wiawa37hbd1h9dbvmyyndzdvz87xqji7lpr9vn8jy";
       Did you mean replaceStrings?
```
