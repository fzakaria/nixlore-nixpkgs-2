From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Fri, 27 Aug 2021 13:01:31 +0000
Message-ID: <135479.rc697421928@nixpkgs.nixlore.dev>
In-Reply-To: <135479.rc695776763@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.rc695776763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r697421928
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/livesplit-core/default.nix b/pkgs/development/libraries/livesplit-core/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "livesplit";
> +    repo = pname;
> +    rev = "6fb02347f0ec4db8fb4bd8e284f8a8bc71e15686";
> +    sha256 = "0279hmlcdpbd5g6x02vp8gq8zj8j37kzw6d5k892rp5fr4z5xkga";
> +  };
> +
> +  cargoPatches = [ ./Cargo.lock ];
> +  cargoSha256 = "1g3x9aaq108lnk1yvyhqkwyzwfxias12z2bkbi8s8qyk3z3vgg22";

The patch is needed because `buildRustPackage` requires [1] a `Cargo.lock` file and `livesplit-core` does not provide it. This is the right behavior for a library though. I assume `buildRustApplication` usually isn't used to package libraries.

@bhipple (based on your rust-related contributions to the manual): Is there a better way to handle a non-rust application that depends on a rust library?

[1] https://github.com/NixOS/nixpkgs/blob/a3925908e47a25698eca625248e2664f37346e70/doc/languages-frameworks/rust.section.md#compiling-rust-applications-with-cargo-compiling-rust-applications-with-cargo
