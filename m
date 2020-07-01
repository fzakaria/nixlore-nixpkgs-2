From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Wed, 01 Jul 2020 22:42:54 +0000
Message-ID: <91342.rc448653160@nixpkgs.nixlore.dev>
In-Reply-To: <91342.patch.0a49a0904a06@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.patch.0a49a0904a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r448653160
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1490,6 +1490,9 @@ in {
>      inherit (pkgs) sentencepiece pkgconfig;
>    };
>  
> +  tokenizers = disabledIf (!isPy3k)
> +    (callPackage ../development/python-modules/tokenizers { });

Move disable to within module. See other comments
```suggestion
  tokenizers = callPackage ../development/python-modules/tokenizers { };
```
