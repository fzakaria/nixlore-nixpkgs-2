From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:36:54 +0000
Message-ID: <121412.rc624540700@nixpkgs.nixlore.dev>
In-Reply-To: <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev> <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412#discussion_r624540700
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7886,6 +7886,8 @@ in
>  
>    rarian = callPackage ../development/libraries/rarian { };
>  
> +  ratarmount = python3Packages.callPackage ../tools/archivers/ratarmount { };

According to the readme, this is meant to also be used as an application. Do you mind adding the following to `pkgs/top-level/all-packages.nix`:
```
  <pkg-name> = with python3Packages; toPythonApplication <python-module>;
```
More information on this can be found [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function)
