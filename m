From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphotos-sync: 2.14.2 -> 3.04
Date: Fri, 17 Jun 2022 02:10:19 +0000
Message-ID: <177358.rc899695507@nixpkgs.nixlore.dev>
In-Reply-To: <177358.rc899662461@nixpkgs.nixlore.dev>
References: <177358@nixpkgs.nixlore.dev> <177358.rc899662461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177358#discussion_r899695507
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -1,54 +1,80 @@
> [...]
> +    types-pyyaml
> +    types-requests
>    ];
>  
> +  postPatch = ''
> +    # this is a patched release that we include via packageOverrides above
> +    substituteInPlace setup.cfg \
> +      --replace " @ https://github.com/gilesknap/google-auth-library-python-oauthlib/archive/refs/tags/v0.5.2b1.zip" ""

It fails after build, during install:
```
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./gphotos_sync-3.4-py3-none-any.whl
Collecting google-auth-oauthlib@ https://github.com/gilesknap/google-auth-library-python-oauthlib/archive/refs/tags/v0.5.2b1.zip
  WARNING: Retrying (Retry(total=4, connect=None, read=None, redirect=None, status=None)) after connection broken by 'NewConnectionError('<pip._vendor.urllib3.connection.HTTPSConnection object at 0x7ffff5377fa0>: Failed to establish a new connection: [Errno -3] Temporary failure in name resolution')': /gilesknap/google-auth-library-python-oauthlib/archive/refs/tags/v0.5.2b1.zip
```
