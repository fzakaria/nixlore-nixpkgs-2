From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Tue, 27 Dec 2022 23:24:28 +0000
Message-ID: <194475.rc1057973006@nixpkgs.nixlore.dev>
In-Reply-To: <194475.rc1057905847@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.rc1057905847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1057973006
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -86,22 +75,31 @@ let
> [...]
> +
> +  inherit cargoDeps;
>  
> -  cargoBuildType = buildType;
> +  buildAndTestSubdir = previousAttrs.buildAndTestSubdir or null;
> +
> +  cargoBuildType =
> +    assert buildType == "release" || buildType == "debug";

Due to the evaluation model of `finalAttrs`, the assertions can not be kept in the place they were before. Citing from the PR description:

> Asserts involving attributes from `finalAttrs` have to be "hidden" inside of values. Right now, I moved them to the respective attributes/variables; another option would be to put them into a dedicated `asserts` attribute, i.e. `asserts = assert (all asserts here); "";`.
