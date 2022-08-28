From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth: fix tests on M1 Macs
Date: Sun, 28 Aug 2022 11:20:47 +0000
Message-ID: <188596.rc956711308@nixpkgs.nixlore.dev>
In-Reply-To: <188596.patch.1bb567545cb3@nixpkgs.nixlore.dev>
References: <188596@nixpkgs.nixlore.dev> <188596.patch.1bb567545cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188596#discussion_r956711308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -48,6 +48,7 @@ buildPythonPackage rec {
>      ];
>      enterprise_cert = [
>        cryptography
> +    ] ++ lib.optionals (!stdenv.isDarwin || !stdenv.isAarch64) [

```suggestion
```
This does not reflect upstream, so we are not doing to do it. https://github.com/googleapis/google-auth-library-python/blob/main/setup.py#L43 Rather we should conditionally remove enterprise_cert from checkInputs and disable the failing tests for M1 Macs only.
