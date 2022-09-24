From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dm-sonnet: mark broken
Date: Sat, 24 Sep 2022 22:07:36 +0000
Message-ID: <192655.rc979322207@nixpkgs.nixlore.dev>
In-Reply-To: <192655.patch.87e92f312182@nixpkgs.nixlore.dev>
References: <192655@nixpkgs.nixlore.dev> <192655.patch.87e92f312182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192655#discussion_r979322207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
> @@ -50,5 +50,11 @@ buildPythonPackage rec {
>      homepage = "https://github.com/deepmind/sonnet";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ onny ];
> +    broken = true; # at 2022-09-23
> +      #  > WARNING: Retrying (Retry(total=0, connect=None, read=None, redirect=None, status=None)) after connection broken by
> +      #      'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff5950cd0>:
> +      #        Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /simple/etils/
> +      #  > ERROR: Could not find a version that satisfies the requirement etils[epath] (from versions: none)

```suggestion
```

This boilds down to etils missing and the comment goes above the line it belongs to.
