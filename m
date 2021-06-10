From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: allow passing flags to the test suite(s)
Date: Thu, 10 Jun 2021 00:56:37 +0000
Message-ID: <126364.rc648777048@nixpkgs.nixlore.dev>
In-Reply-To: <126364.patch.57ec1813fff2@nixpkgs.nixlore.dev>
References: <126364@nixpkgs.nixlore.dev> <126364.patch.57ec1813fff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126364#discussion_r648777048
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -58,7 +58,7 @@ in
>  , pkg-configDepends ? [], libraryPkgconfigDepends ? [], executablePkgconfigDepends ? [], testPkgconfigDepends ? [], benchmarkPkgconfigDepends ? []
>  , testDepends ? [], testHaskellDepends ? [], testSystemDepends ? [], testFrameworkDepends ? []
>  , benchmarkDepends ? [], benchmarkHaskellDepends ? [], benchmarkSystemDepends ? [], benchmarkFrameworkDepends ? []
> -, testTarget ? ""
> +, testTarget ? "", testFlags ? []

Since the arguments aren't documented here, I guess you could add a helper function in `haskell.lib` and add documentation and an example for this argument.

Although I don't think that is strictly necessary for this PR to be merged, more of a nice-to-have.

I also don't know bash well enough to work out if the `checkFlagsArray` expression is correct, but it looks like it at least works for your two examples, so it looks good to me!
