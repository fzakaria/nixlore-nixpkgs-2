From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Sun, 26 Jun 2022 14:25:05 +0000
Message-ID: <179159.rc906826591@nixpkgs.nixlore.dev>
In-Reply-To: <179159.patch.fb7630915784@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev> <179159.patch.fb7630915784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#discussion_r906826591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -16,6 +17,8 @@
>  , pytestCheckHook
>  , tornado
>  , trustme
> +, enableBrotli ? true
> +, enableSecure ? !(stdenv.isAarch64 && stdenv.isDarwin)

```suggestion
``` 
This is not allowed in pythonPackages and will cause hard to debug errors.
