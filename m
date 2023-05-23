From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.glean-sdk: unvendor lmdb
Date: Tue, 23 May 2023 11:19:00 +0000
Message-ID: <233593.rc1202113334@nixpkgs.nixlore.dev>
In-Reply-To: <233593.rc1202106051@nixpkgs.nixlore.dev>
References: <233593@nixpkgs.nixlore.dev> <233593.rc1202106051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233593#discussion_r1202113334
X-GitHub-Login: alyssais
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

No? -q would just make the result not show up in the output, but I think it's fine if it does — it helps make it clear what's going on.
