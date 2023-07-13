From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix for python 3.11
Date: Thu, 13 Jul 2023 22:13:09 +0000
Message-ID: <242877.rc1263098049@nixpkgs.nixlore.dev>
In-Reply-To: <242877.patch.9f9b8a073346@nixpkgs.nixlore.dev>
References: <242877@nixpkgs.nixlore.dev> <242877.patch.9f9b8a073346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242877#discussion_r1263098049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -112,7 +112,16 @@ stdenv.mkDerivation {
>      url = "https://github.com/boostorg/math/commit/7d482f6ebc356e6ec455ccb5f51a23971bf6ce5b.patch";
>      relative = "include";
>      sha256 = "sha256-KlmIbixcds6GyKYt1fx5BxDIrU7msrgDdYo9Va/KJR4=";
> -  });
> +  })
> +  ++ lib.optionals (lib.versionOlder version "1.81") [

```suggestion
  }) ++ lib.optionals (lib.versionOlder version "1.81") [
```
