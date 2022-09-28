From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Wed, 28 Sep 2022 09:58:38 +0000
Message-ID: <157161.rc982201856@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc982199554@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc982199554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r982201856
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

Alternatively, `extra-python-packages` could be merged into this test, but I think we'll need the freedom to define multiple test derivations for the driver anyway in the future; e.g. for alternate virtualisation backends such as containers.
