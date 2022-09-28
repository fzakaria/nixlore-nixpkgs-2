From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Wed, 28 Sep 2022 09:56:25 +0000
Message-ID: <157161.rc982199554@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r982199554
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -355,6 +355,7 @@ in
>    nixops = handleTest ./nixops/default.nix {};
>    nixos-generate-config = handleTest ./nixos-generate-config.nix {};
>    nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
> +  nixos-test-driver = handleTest ./nixos-test-driver {};

`extra-python-packages` also tests the driver. Together with your new test, perhaps the `nixosTests.nixos-test-driver` could form a category of tests with `recurseIntoAttrs`. We may even define `nixos-test-driver.passthru.tests` so we get some use out of ofborg.
