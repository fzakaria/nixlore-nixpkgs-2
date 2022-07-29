From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wapm-cli: init at 0.5.5
Date: Fri, 29 Jul 2022 13:22:35 +0000
Message-ID: <183477.rc933259561@nixpkgs.nixlore.dev>
In-Reply-To: <183477.patch.19ec0c81aa16@nixpkgs.nixlore.dev>
References: <183477@nixpkgs.nixlore.dev> <183477.patch.19ec0c81aa16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183477#discussion_r933259561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15086,6 +15086,8 @@ with pkgs;
>  
>    trealla = callPackage ../development/interpreters/trealla { };
>  
> +  wapm-cli = callPackage ../tools/package-management/wapm/cli { };

```suggestion
  wapm-cli = callPackage ../tools/package-management/wapm/cli {
    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
  };
```
