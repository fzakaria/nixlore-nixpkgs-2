From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.glean-sdk: unvendor lmdb
Date: Tue, 23 May 2023 11:15:10 +0000
Message-ID: <233593.rc1202106051@nixpkgs.nixlore.dev>
In-Reply-To: <233593.patch.1b5fc487b7f9@nixpkgs.nixlore.dev>
References: <233593@nixpkgs.nixlore.dev> <233593.patch.1b5fc487b7f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233593#discussion_r1202106051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-sdk/default.nix b/pkgs/development/python-modules/glean-sdk/default.nix
> @@ -57,6 +65,10 @@ buildPythonPackage rec {
>      "test_flipping_upload_enabled_respects_order_of_events"
>    ];
>  
> +  postInstallCheck = lib.optionalString (stdenv.hostPlatform.parsed.kernel.execFormat == lib.systems.parse.execFormats.elf) ''
> +    readelf -a $out/${python.sitePackages}/glean/libglean_ffi.so | grep -F 'Shared library: [liblmdb.so'

```suggestion
    readelf -a $out/${python.sitePackages}/glean/libglean_ffi.so | grep -qF 'Shared library: [liblmdb.so'
```
don't we need ``-q`` here?
