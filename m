From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: fix darwin build
Date: Wed, 12 May 2021 15:58:12 +0000
Message-ID: <122621.rc631177039@nixpkgs.nixlore.dev>
In-Reply-To: <122621.patch.38dd4303f057@nixpkgs.nixlore.dev>
References: <122621@nixpkgs.nixlore.dev> <122621.patch.38dd4303f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122621#discussion_r631177039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix b/pkgs/development/interpreters/acl2/libipasirglucose4/default.nix
> @@ -18,13 +23,16 @@ stdenv.mkDerivation rec {
>    sourceRoot = "sat/glucose4";
>    patches = [ ./0001-Support-shared-library-build.patch ];
>  
> +  makeFlags = [ "CXX=${cxx}" ];

```suggestion
  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
```
