From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: patch test flakiness on i686
Date: Tue, 01 Jun 2021 20:54:37 +0000
Message-ID: <125185.rc643472114@nixpkgs.nixlore.dev>
In-Reply-To: <125185.rc643414347@nixpkgs.nixlore.dev>
References: <125185@nixpkgs.nixlore.dev> <125185.rc643414347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125185#discussion_r643472114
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

The problem is if an update causes the patch to not apply most likely no one will notice it.

Also the problem with the short rev is that I could create a commit that begins with 6f40571a which causes the URL to return a 404 and essentially DOSing people who can't cache the file.
