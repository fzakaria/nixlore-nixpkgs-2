From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rome: init at 12.1.0
Date: Sat, 06 May 2023 19:02:48 +0000
Message-ID: <205414.rc1186734679@nixpkgs.nixlore.dev>
In-Reply-To: <205414.patch.b441d69ae250@nixpkgs.nixlore.dev>
References: <205414@nixpkgs.nixlore.dev> <205414.patch.b441d69ae250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205414#discussion_r1186734679
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17667,6 +17667,10 @@ with pkgs;
>  
>    rolespec = callPackage ../development/tools/misc/rolespec { };
>  
> +  rome = callPackage ../development/tools/rome {
> +    inherit (darwin.apple_sdk.frameworks) Security;
> +  };

```suggestion
  rome = callPackage ../development/tools/rome { };
```

Build currently fails since `Security` is an unexpected argument after your recent changes:

```console
error: anonymous function at /home/felschr/.cache/nixpkgs-review/pr-205414-1/nixpkgs/pkgs/development/tools/rome/default.nix:1:1 called with unexpected argument 'Security'
```
