From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/honk: init
Date: Thu, 17 Aug 2023 20:48:07 +0000
Message-ID: <249765.rc1297733669@nixpkgs.nixlore.dev>
In-Reply-To: <249765.patch.48de649336a5@nixpkgs.nixlore.dev>
References: <249765@nixpkgs.nixlore.dev> <249765.patch.48de649336a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249765#discussion_r1297733669
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -344,6 +344,7 @@ in {
>    hedgedoc = handleTest ./hedgedoc.nix {};
>    herbstluftwm = handleTest ./herbstluftwm.nix {};
>    homepage-dashboard = handleTest ./homepage-dashboard.nix {};
> +  honk = handleTest ./honk.nix {};

The manual recommends using `runTest` here and dropping the call to the `make-test-python` function in the test file. You just define the test module in the test file, without wrapping it in any function call, and then call `runTest` on it.

Reference to the manual: https://nixos.org/manual/nixos/stable/#sec-calling-nixos-tests
