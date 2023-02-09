From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Thu, 09 Feb 2023 01:49:01 +0000
Message-ID: <215330.rc1100882923@nixpkgs.nixlore.dev>
In-Reply-To: <215330.patch.69978dcb2ac0@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.patch.69978dcb2ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1100882923
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -34,12 +36,17 @@ rustPlatform.buildRustPackage rec {
>        openssl
>      ];
>  
> -  # flag added because without end-to-end testing is ran which requires
> -  # additional tooling and servers to test
> +  # TODO: is there a way to spawn an IMAP server to run integration
> +  # tests?

Hi @soywod,
Nice to meet you here. :wave: 

It could be good to cover the integration test for the app in Rust.
Rust By Example also suggests a way to set up an integration test.
https://doc.rust-lang.org/rust-by-example/testing/integration_testing.html

If you think, the integration test will not really run every time and need to run dependent on the environment smartly without flags.  `test-with` could be a solution for you.
https://github.com/yanganto/test-with

Here is my suggestion to do this, and happy to help you set up the integration test.
An IMAP server executable binary could be set in `nativeCheckInputs` for nix (It is a dependency for `cargo test`),  such that the test in Rust can now setup it up and do integration tests when the nix package is building.  And use [executable condition](https://github.com/yanganto/test-with#executable-condition) of `test-with`, such that we don't need a cargoTestFlag, and other contributors will not worry to run test cases without the corresponding IMAP server on their environment.
