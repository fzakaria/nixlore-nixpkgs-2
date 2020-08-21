From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 21 Aug 2020 07:07:25 +0000
Message-ID: <95542.rc474451951@nixpkgs.nixlore.dev>
In-Reply-To: <95542.patch.d884b2d877cf@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev> <95542.patch.d884b2d877cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#discussion_r474451951
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -66,14 +72,126 @@ let
> [...]
> +      path = "${rustSrc}/liballoc/lib.rs"
> +      [patch.crates-io.rustc-std-workspace-core]
> +      path = "${rustSrc}/tools/rustc-std-workspace-core"
> +
> +      ${sysrootProfileToml}
> +      EOF
> +
> +      cat << EOF > $out/Cargo.lock

Is there a way to move `Cargo.toml` and `Cargo.lock` out of the nix file? That way there might also a chance to use `cargo` to update this lock file.
