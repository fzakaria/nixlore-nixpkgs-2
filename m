From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: unbreak on aarch64-darwin
Date: Mon, 04 Jul 2022 15:01:01 +0000
Message-ID: <176153.rc913083939@nixpkgs.nixlore.dev>
In-Reply-To: <176153.patch.cdaaedd8078e@nixpkgs.nixlore.dev>
References: <176153@nixpkgs.nixlore.dev> <176153.patch.cdaaedd8078e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176153#discussion_r913083939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -66,7 +71,10 @@ buildPythonPackage rec {
>      # Work around "OSError: AF_UNIX path too long"
>      # https://github.com/MagicStack/uvloop/issues/463
>      export TMPDIR="/tmp"
> -   '' + ''
> +  '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
> +    substituteInPlace tests/test_tcp.py \
> +            --replace "from OpenSSL import SSL as openssl_ssl" ""
> +  '' + ''

```suggestion
  '' + ''
    substituteInPlace tests/test_tcp.py \
      --replace "from OpenSSL import SSL as openssl_ssl" ""
```
