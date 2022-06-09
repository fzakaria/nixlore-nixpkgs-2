From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra-cpp-driver: init at 2.16.2
Date: Thu, 09 Jun 2022 20:17:52 +0000
Message-ID: <176535.rc893918126@nixpkgs.nixlore.dev>
In-Reply-To: <176535.patch.ac769bb15800@nixpkgs.nixlore.dev>
References: <176535@nixpkgs.nixlore.dev> <176535.patch.ac769bb15800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176535#discussion_r893918126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cassandra-cpp-driver/default.nix b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
> @@ -0,0 +1,37 @@
> +{ fetchFromGitHub,
> +  lib, stdenv,
> +  cmake, zlib, libuv, openssl,
> +  examples ? false
> +}: stdenv.mkDerivation rec {

```suggestion

{ fetchFromGitHub
, lib, stdenv
, cmake, zlib, libuv, openssl
, examples ? false
}:

stdenv.mkDerivation rec {
```

examples is a very vague flag. I assume this builds the examples? If so it should be named something like buildExamples to make that more clear.
