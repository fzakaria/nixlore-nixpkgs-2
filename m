From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python310Packages.google-auth: remove pyopenssl
Date: Mon, 04 Jul 2022 09:35:58 +0000
Message-ID: <180082.rc912818145@nixpkgs.nixlore.dev>
In-Reply-To: <180082.r1027285555@nixpkgs.nixlore.dev>
References: <180082@nixpkgs.nixlore.dev> <180082.r1027285555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180082#discussion_r912818145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -29,8 +29,12 @@ buildPythonPackage rec {
> [...]
>      rsa
> -    pyopenssl
>      pyu2f
> +  ] ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) [
> +    # pyopenssl is broken on aarch64-darwin https://github.com/NixOS/nixpkgs/pull/172397
> +    # It's in `extras_require` (optional), and only needed if mTLS feature is
> +    # enabled (disabled by default) https://github.com/googleapis/google-auth-library-python/pull/697
> +    pyopenssl

```suggestion
```
