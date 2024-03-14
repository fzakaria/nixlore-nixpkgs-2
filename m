From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openenclave: init at 0.14.0
Date: Thu, 14 Mar 2024 18:54:27 +0000
Message-ID: <129388.rc1525357206@nixpkgs.nixlore.dev>
In-Reply-To: <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
References: <129388@nixpkgs.nixlore.dev> <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129388#discussion_r1525357206
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openenclave/default.nix b/pkgs/development/libraries/openenclave/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +, fetchurl
> +, fetchFromGitHub
> +, openssl
> +, perl
> +, valgrind
> +, doxygen
> +, python3
> +}:

I have a few suggestions about this part:

- I think that it’s a little bit weird to have a function that returns a function. Why not just have a single function?
- The name “type” is a little bit vague. I would use the name “teeType” instead, or something else more descriptive.
- I think that this would be a good place to use [`lib.asserts.assertOneOf`](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.asserts.assertOneOf).

With all that said, here’s what I would do

### `pkgs/development/libraries/openenclave/default.nix`

```nix
{ lib
, gdb
, gccStdenv
, cmake
, llvmPackages_8
, fetchurl
, fetchFromGitHub
, openssl
, perl
, valgrind
, doxygen
, python3
, teeType
}:
assert lib.asserts.assertOneOf "teeType" teeType [ "sgx" ];
```

### `pkgs/top-level/all-packages.nix`

```nix
  openenclave-sgx = callPackage ../development/libraries/openenclave { teeType = "sgx";  };
```
