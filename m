From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aoc-cli: init at 0.11.0
Date: Wed, 07 Dec 2022 00:01:35 +0000
Message-ID: <204187.rc1041600848@nixpkgs.nixlore.dev>
In-Reply-To: <204187.rc1038978686@nixpkgs.nixlore.dev>
References: <204187@nixpkgs.nixlore.dev> <204187.rc1038978686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204187#discussion_r1041600848
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3365,6 +3365,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  aoc-cli = callPackage ../tools/misc/aoc-cli { 
> +    inherit (darwin.apple_sdk.frameworks) Security;

You can remove this line and add

```nix
let
  inherit (darwin.apple_sdk.frameworks) Security;
in
stdenv.mkDerivation ...
```

to default.nix file.
