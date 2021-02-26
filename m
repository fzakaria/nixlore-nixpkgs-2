From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Fri, 26 Feb 2021 17:56:01 +0000
Message-ID: <106063.rc583816952@nixpkgs.nixlore.dev>
In-Reply-To: <106063.patch.fe31e2821da3@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev> <106063.patch.fe31e2821da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r583816952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11597,7 +11597,7 @@ in
>    }));
>    spidermonkey_60 = callPackage ../development/interpreters/spidermonkey/60.nix { };
>    spidermonkey_68 = callPackage ../development/interpreters/spidermonkey/68.nix { };
> -  spidermonkey_78 = callPackage ../development/interpreters/spidermonkey/78.nix { };
> +  spidermonkey_78 = callPackage ../development/interpreters/spidermonkey/78.nix { inherit (rustPackages_1_45) cargo rustc; };

```suggestion
  spidermonkey_78 = callPackage ../development/interpreters/spidermonkey/78.nix {
    inherit (rustPackages_1_45) cargo rustc;
  };
```
