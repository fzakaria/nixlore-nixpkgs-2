From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpv: init at 0.8.1
Date: Mon, 15 May 2023 13:35:34 +0000
Message-ID: <229180.rc1193848493@nixpkgs.nixlore.dev>
In-Reply-To: <229180.patch.88e57d0bb238@nixpkgs.nixlore.dev>
References: <229180@nixpkgs.nixlore.dev> <229180.patch.88e57d0bb238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229180#discussion_r1193848493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpv/default.nix b/pkgs/applications/graphics/vpv/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  cmakeFlags = [
> +    "-DUSE_GDAL=ON"
> +    "-DUSE_OCTAVE=ON"
> +    "-DVPV_VERSION=v${finalAttrs.version}"
> +    "-DBUILD_TESTING=ON"
> +  ];
> +
> +  doCheck = true;

fails to build

```
---- tests::test_fuzzy_path_finder_multiple_results_spaces stdout ----
thread 'tests::test_fuzzy_path_finder_multiple_results_spaces' panicked at 'assertion failed: `(left == right)`
  left: `["fo ob arimage.png", "foobarm age.p ng", "f oobarimae.jpg"]`,
 right: `["fo ob arimage.png", "foobarm age.p ng"]`', src/lib.rs:300:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
