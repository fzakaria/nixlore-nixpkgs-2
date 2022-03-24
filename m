From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.44.0 -> 0.60.0
Date: Thu, 24 Mar 2022 10:14:56 +0000
Message-ID: <165473.c1077460860@nixpkgs.nixlore.dev>
In-Reply-To: <165473@nixpkgs.nixlore.dev>
References: <165473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165473#issuecomment-1077460860
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails for me to build with:
>
> ```
> error: failed to parse manifest at `/build/source/Cargo.toml`
> 
> Caused by:
>   feature `strip` is required
> 
>   The package requires the Cargo feature called `strip`, but that feature is not stabilized in this version of Cargo (1.58.0).
>   Consider adding `cargo-features = ["strip"]` to the top of Cargo.toml (above the [package] table) to tell Cargo you are opting in to use this unstable feature.
>   See https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#profile-strip-option for more information about the status of this feature.
> Traceback (most recent call last):
>   File "/nix/store/j7ch56k5zi1vrww9gh4wj2apnshqq809-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
>     main()
>   File "/nix/store/j7ch56k5zi1vrww9gh4wj2apnshqq809-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
>     assert list(data.keys()) == ["source"]
> AssertionError
> ```
You can easyily add `cargo-features = ["strip"]` to Cargo.toml in line 1 - it however then starts failing with "-Z is a nightly feature" (something along this). That's why I added that oxalica overlay to use rust nightly.
