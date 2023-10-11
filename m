From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Wed, 11 Oct 2023 16:54:01 +0000
Message-ID: <251465.rc1355376222@nixpkgs.nixlore.dev>
In-Reply-To: <251465.patch.673432ef6ea1@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.patch.673432ef6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1355376222
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -803,6 +805,10 @@ with pkgs;
>  
>    sea-orm-cli = callPackage ../development/tools/sea-orm-cli { };
>  
> +  vcpkg-tool = callPackage ../development/tools/vcpkg-tool { fmt = fmt_10; };

Since we are now in the by-name era, can you move this file `development/tools/vcpkg-tool/default.nix` to `by-name/vc/vcpkg-tool/package.nix`?

```suggestion
  vcpkg-tool = callPackage ../by-name/vc/vcpkg-tool/package.nix { 
    fmt = fmt_10; 
  };
```
