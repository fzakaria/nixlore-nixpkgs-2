From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webssh: init at 1.5.3
Date: Tue, 18 May 2021 01:54:44 +0000
Message-ID: <122559.rc633976247@nixpkgs.nixlore.dev>
In-Reply-To: <122559.patch.edca5eb7ff6e@nixpkgs.nixlore.dev>
References: <122559@nixpkgs.nixlore.dev> <122559.patch.edca5eb7ff6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122559#discussion_r633976247
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8647,6 +8647,8 @@ in {
>  
>    websockify = callPackage ../development/python-modules/websockify { };
>  
> +  webssh = callPackage ../development/python-modules/webssh { };

According to the readme, this is meant to also be used as an application. Do you mind adding the following to `pkgs/top-level/all-packages.nix`:
```
  <pkg-name> = with python3Packages; toPythonApplication <python-module>;
```
More information on this can be found [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function)
