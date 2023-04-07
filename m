From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 03:03:34 +0000
Message-ID: <225054.rc1160402640@nixpkgs.nixlore.dev>
In-Reply-To: <225054.patch.3fdb0346d778@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev> <225054.patch.3fdb0346d778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#discussion_r1160402640
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16755,6 +16755,7 @@ with pkgs;
>    php80Extensions = recurseIntoAttrs php80.extensions;
>    php80Packages = recurseIntoAttrs php80.packages;
>  
> +  phpactor = callPackage ../development/tools/phpactor { composer = phpPackages.composer; };

```suggestion
  phpactor = callPackage ../development/tools/phpactor {  inherit (__splicedPackages.phpPackages) composer; };
```

`__splicedPackages` so cross works
