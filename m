From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwninit: init at 3.2.0
Date: Wed, 08 Jun 2022 00:44:55 +0000
Message-ID: <176458.rc891818385@nixpkgs.nixlore.dev>
In-Reply-To: <176458.patch.8866bb653dfc@nixpkgs.nixlore.dev>
References: <176458@nixpkgs.nixlore.dev> <176458.patch.8866bb653dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176458#discussion_r891818385
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9600,6 +9600,8 @@ with pkgs;
>  
>    pwndbg = callPackage ../development/tools/misc/pwndbg { };
>  
> +  pwninit = callPackage ../development/tools/misc/pwninit { };

```suggestion
  pwninit = callPackage ../development/tools/misc/pwninit {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
