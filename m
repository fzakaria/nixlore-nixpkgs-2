From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sat, 15 Apr 2023 15:03:10 +0000
Message-ID: <201027.rc1167564293@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.9f05297dc887@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.9f05297dc887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1167564293
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/fetch-dart-deps/default.nix b/pkgs/build-support/dart/fetch-dart-deps/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +      dontStrip = true;
> +      dontMoveSbin = true;
> +      dontPatchELF = true;
> +
> +      outputHashAlgo = "sha256";
> +      outputHashMode = "recursive";
> +      outputHash = if vendorHash != "" then vendorHash else lib.fakeSha256;
> +    } // drvArgs);

Wouldn't this override the `name` declared at line 59 and throw an error if pname is passed in buildDrvArgs (since you can't have both pname and name)?
