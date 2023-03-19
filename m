From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Sun, 19 Mar 2023 20:32:53 +0000
Message-ID: <215400.rc1141464422@nixpkgs.nixlore.dev>
In-Reply-To: <215400.rc1141464192@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.rc1141464192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1141464422
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15703,6 +15703,9 @@ with pkgs;
>    cargo-edit = callPackage ../development/tools/rust/cargo-edit {
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
> +  cargo-leptos = callPackage ../development/tools/rust/cargo-leptos {
> +    inherit (darwin.apple_sdk.frameworks) Security;

Actually that issue is not as clear as I thought it was, so let me explain some more: we'd like to move towards the style of taking `darwin`  as a package input, rather than inheriting things from it in `callPackage`.
