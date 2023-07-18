From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nickel: disable checks on Darwin
Date: Tue, 18 Jul 2023 08:41:29 +0000
Message-ID: <243989.rc1266443105@nixpkgs.nixlore.dev>
In-Reply-To: <243989.patch.a40bd9c7484b@nixpkgs.nixlore.dev>
References: <243989@nixpkgs.nixlore.dev> <243989.patch.a40bd9c7484b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243989#discussion_r1266443105
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nickel/default.nix b/pkgs/development/interpreters/nickel/default.nix
> @@ -24,6 +24,9 @@ rustPlatform.buildRustPackage rec {
>      python3
>    ];
>  
> +  # Disable checks on Darwin because of issue described in https://github.com/tweag/nickel/pull/1454
> +  doCheck = !rustPlatform.rust.rustc.stdenv.isDarwin;

```suggestion
  doCheck = !stdenv.isDarwin;
```
and add `stdenv` to the arguments list.
