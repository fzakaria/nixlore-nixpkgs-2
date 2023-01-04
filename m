From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.1.3 -> 2.1.4
Date: Wed, 04 Jan 2023 19:14:08 +0000
Message-ID: <208957.rc1061805763@nixpkgs.nixlore.dev>
In-Reply-To: <208957.patch.b3f148a4d072@nixpkgs.nixlore.dev>
References: <208957@nixpkgs.nixlore.dev> <208957.patch.b3f148a4d072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208957#discussion_r1061805763
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15164,7 +15164,9 @@ with pkgs;
>  
>    opaline = callPackage ../development/tools/ocaml/opaline { };
>  
> -  opam = callPackage ../development/tools/ocaml/opam { };
> +  opam = callPackage ../development/tools/ocaml/opam {
> +    inherit (darwin.apple_sdk.frameworks) Foundation;

```suggestion
    inherit (darwin.apple_sdk.frameworks) CoreServices Foundation;
```
