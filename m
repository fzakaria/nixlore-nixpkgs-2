From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Tue, 16 Mar 2021 00:27:41 +0000
Message-ID: <116302.rc594779424@nixpkgs.nixlore.dev>
In-Reply-To: <116302.patch.88f611fc1b4c@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.patch.88f611fc1b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r594779424
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -572,6 +572,8 @@ let
>  
>      lua-ml = callPackage ../development/ocaml-modules/lua-ml { };
>  
> +    luv = callPackage ../development/ocaml-modules/luv { };

Make sure `file` comes from top-level, it's easily imaginable we'll have a ocaml package named `file` one day.

```suggestion
    luv = callPackage ../development/ocaml-modules/luv {
      inherit (pkgs) file;
    };
```
