From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html5validator: init at 0.3.3
Date: Fri, 12 Jun 2020 17:06:30 +0000
Message-ID: <90190.rc439541139@nixpkgs.nixlore.dev>
In-Reply-To: <90190.patch.39b081fcd73a@nixpkgs.nixlore.dev>
References: <90190@nixpkgs.nixlore.dev> <90190.patch.39b081fcd73a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90190#discussion_r439541139
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26814,4 +26814,8 @@ in
>    vpsfree-client = callPackage ../tools/virtualization/vpsfree-client {};
>  
>    gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
> +
> +  html5validator = callPackage ../applications/misc/html5validator {
> +    inherit (python36Packages) buildPythonPackage nose;
> +  };

use python package scope
```suggestion
  html5validator = python36Packages.callPackage ../applications/misc/html5validator { };
```
