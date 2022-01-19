From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Wed, 19 Jan 2022 21:27:18 +0000
Message-ID: <155149.rc788151872@nixpkgs.nixlore.dev>
In-Reply-To: <155149.patch.ab9afe67f143@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.patch.ab9afe67f143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r788151872
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # related to the Cargo.lock file
> +  cargoSha256 = "0wj6rlj5iyzgx5xxzd4mmza2kiwfnpyi918w7gb03hqppzd2xkrr";
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
> +
> +  # Test 01 tries to create a wireguard interface, which requires sudo.
> +  doCheck = false;

This completely disables tests. If the test run with `checkFlags = "--test 02_";` you should set this to `doCheck = true`;
