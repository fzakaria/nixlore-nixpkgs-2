From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sanic: fix build on aarch64
Date: Mon, 09 May 2022 23:21:17 +0000
Message-ID: <172155.rc868581804@nixpkgs.nixlore.dev>
In-Reply-To: <172155.patch.e9762099b322@nixpkgs.nixlore.dev>
References: <172155@nixpkgs.nixlore.dev> <172155.patch.e9762099b322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172155#discussion_r868581804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -125,8 +125,16 @@ buildPythonPackage rec {
>      "test_raw_headers"
>      # noisy_exceptions sometimes missing from sanic stdout
>      "test_noisy_exceptions"
> +    # test fail on aarch64
> +  ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [

```suggestion
  ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
    # test fail on aarch64
```
