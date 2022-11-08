From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: allow building with pthread support
Date: Tue, 08 Nov 2022 11:48:44 +0000
Message-ID: <194443.rc1016515059@nixpkgs.nixlore.dev>
In-Reply-To: <194443.patch.dd62635d97eb@nixpkgs.nixlore.dev>
References: <194443@nixpkgs.nixlore.dev> <194443.patch.dd62635d97eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194443#discussion_r1016515059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfs/default.nix b/pkgs/development/libraries/libnfs/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, enableMultithreading ? false }:

```suggestion
{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, enableMultithreading ? true }:
```
Do we need the option at all? If not we might as well remove it.
