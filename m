From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mkCoqDerivation: add a lib.overrideCoqDerivation function
Date: Sat, 03 Sep 2022 11:59:08 +0000
Message-ID: <188766.rc962145185@nixpkgs.nixlore.dev>
In-Reply-To: <188766.rc962106346@nixpkgs.nixlore.dev>
References: <188766@nixpkgs.nixlore.dev> <188766.rc962106346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188766#discussion_r962145185
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/coq/overrideCoqDerivation/default.nix b/pkgs/test/coq/overrideCoqDerivation/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      {
> +        defaultVersion = "9999";
> +        release."9999".sha256 = lib.fakeSha256;
> +      }
> +      coqPackages.QuickChick;
> +in
> +
> +runCommandNoCC

What's the reasoning for preferring `runCommand` instead of `runCommandNoCC`?  I was under the impression that `runCommandNoCC` should be used over `runCommand` because `runCommandNoCC` doesn't pull in a whole C toolchain, thus making the build-time dependencies for the derivation a little smaller.
