From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osx-cpu-temp: Init at 1.0
Date: Mon, 07 Dec 2020 19:04:08 +0000
Message-ID: <105938.rc537754847@nixpkgs.nixlore.dev>
In-Reply-To: <105938.patch.9fbe8cc64b0b@nixpkgs.nixlore.dev>
References: <105938@nixpkgs.nixlore.dev> <105938.patch.9fbe8cc64b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105938#discussion_r537754847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18118,6 +18118,8 @@ in
>  
>    openisns = callPackage ../os-specific/linux/open-isns { };
>  
> +  osx-cpu-temp = callPackage ../os-specific/darwin/osx-cpu-temp { };

```suggestion
  osx-cpu-temp = callPackage ../os-specific/darwin/osx-cpu-temp {
    inherit (pkgs.darwin.apple_sdk.frameworks) IOKit;
  };
```
