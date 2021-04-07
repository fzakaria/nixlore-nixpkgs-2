From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unstable-2020-11-22 -> 20210407-nightly
Date: Wed, 07 Apr 2021 07:41:47 +0000
Message-ID: <118712.c814683240@nixpkgs.nixlore.dev>
In-Reply-To: <118712@nixpkgs.nixlore.dev>
References: <118712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118712#issuecomment-814683240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still get an error on this, any ideas?:
>
> ```
> $ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/pinpox/.cache/nixpkgs-review/pr-118712/build.nix
> error: builder for '/nix/store/2hw8yj4vljn7s46nrsxim3i49hc0zja7-wezterm-20210407-nightly-vendor.tar.gz.drv' failed with exit code 1;
>        last 10 log lines:
>        > Caused by:
>        >   feature `resolver` is required
>        >
>        >   consider adding `cargo-features = ["resolver"]` to the manifest
>        > Traceback (most recent call last):
>        >   File "/nix/store/4pvjb8h2cyzxbqc4angl6f4g9jnx1qxw-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
>        >     main()
>        >   File "/nix/store/4pvjb8h2cyzxbqc4angl6f4g9jnx1qxw-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
>        >     assert list(data.keys()) == ["source"]
>        > AssertionError
>        For full logs, run 'nix log /nix/store/2hw8yj4vljn7s46nrsxim3i49hc0zja7-wezterm-20210407-nightly-vendor.tar.gz.drv'.
> error: 1 dependencies of derivation '/nix/store/kk9hpwg1yi9qahwxb5ppw238g7nhv0yd-wezterm-20210407-nightly.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/crdw3ihn4a426w1g286dgk6lv5x18mx7-env.drv' failed to build
> ```
Try setting ``cargoBuildFlags = [ "--features resolver" ];``. If it can't find that feature we need rust 1.51 which is the case since https://github.com/wez/wezterm/commit/dbd7fc28a5350b6f7a9f3a8d1d5571197df3ab80.
