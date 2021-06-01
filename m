From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: patch test flakiness on i686
Date: Tue, 01 Jun 2021 19:14:45 +0000
Message-ID: <125185.rc643414347@nixpkgs.nixlore.dev>
In-Reply-To: <125185.patch.cb58ba1c5515@nixpkgs.nixlore.dev>
References: <125185@nixpkgs.nixlore.dev> <125185.patch.cb58ba1c5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125185#discussion_r643414347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -24,7 +24,13 @@ stdenv.mkDerivation rec {
>      # This patches makes sure we do not attempt to use the MD5 implementation
>      # of the host platform when running the tests
>      ./playtests-darwin.patch
> -  ];
> +  ] ++ lib.optional stdenv.is32bit
> +    (fetchpatch { # https://github.com/facebook/zstd/pull/2606
> +      name = "test-memory-usage.diff";
> +      url = "https://github.com/facebook/zstd/commit/6f40571a.diff";

This should be the long rev ``6f40571ae2feb8bfa0a56f9871b6ee3084085fc2`` and also we can probably apply it unconditionally which probably prevents a breakage on the next update cause no one tests i686 tbh.
