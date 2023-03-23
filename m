From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Thu, 23 Mar 2023 14:27:39 +0000
Message-ID: <215400.rc1146286739@nixpkgs.nixlore.dev>
In-Reply-To: <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1146286739
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15974,6 +15974,9 @@ with pkgs;
>    cargo-edit = callPackage ../development/tools/rust/cargo-edit {
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
> +  cargo-leptos = callPackage ../development/tools/rust/cargo-leptos {
> +    inherit (darwin.apple_sdk.frameworks) Security;

You will need to include CoreServices here, or just take `darwin` as the package argument, and then inherit the relevant frameworks in a `let ... in ...` binding.
