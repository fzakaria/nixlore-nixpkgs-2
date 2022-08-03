From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.ocaml=5Fintrinsics:_0.15.0_?= =?utf-8?q?=E2=86=92_0.15.2_and_related_fixes?=
Date: Wed, 03 Aug 2022 12:03:17 +0000
Message-ID: <182694.rc936580517@nixpkgs.nixlore.dev>
In-Reply-To: <182694.patch.e8124d558fbb@nixpkgs.nixlore.dev>
References: <182694@nixpkgs.nixlore.dev> <182694.patch.e8124d558fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182694#discussion_r936580517
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4315,8 +4315,6 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> -  patdiff = callPackage ../tools/misc/patdiff { };

Could we keep this as a top-level alias like we do for other CLI tools that happen to be written in OCaml?

Removing it completely is a breaking change for folks who are using it:

```
error: undefined variable 'patdiff'
```

Here's a PR: https://github.com/NixOS/nixpkgs/pull/185003/
