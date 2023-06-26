From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: fix cmake config install path for headers
Date: Mon, 26 Jun 2023 22:10:37 +0000
Message-ID: <235850.rc1242867819@nixpkgs.nixlore.dev>
In-Reply-To: <235850.rc1215923569@nixpkgs.nixlore.dev>
References: <235850@nixpkgs.nixlore.dev> <235850.rc1215923569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235850#discussion_r1242867819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  patches = [ ./fix-cmake-header-path.diff ];

Ideally, this would still have a comment with link:

```suggestion
  patches = [
    # Fix header path including prefix twice.
    # https://github.com/osqp/osqp/pull/481
    ./fix-cmake-header-path.diff
  ];
```
