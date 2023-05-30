From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Tue, 30 May 2023 17:16:24 +0000
Message-ID: <157161.rc1210585110@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc982199554@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc982199554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r1210585110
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

I did the thing:

https://github.com/NixOS/nixpkgs/blob/563c3fb69742d2235f735aad75e3346f833ea720/nixos/tests/all-tests.nix#L87-L91

That means that the name is now "taken", but something like `nixos-test-driver.driver` should be fine.
