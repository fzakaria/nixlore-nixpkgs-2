From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Tue, 13 Jul 2021 18:09:18 +0000
Message-ID: <130063.rc668999446@nixpkgs.nixlore.dev>
In-Reply-To: <130063.rc668981324@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev> <130063.rc668981324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#discussion_r668999446
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -35,6 +35,22 @@ let
> [...]
>  
> +    hyperspace-cli = super."@hyperspace/cli".override {
> +      buildInputs = [
> +        pkgs.makeWrapper
> +        pkgs.nodePackages.node-gyp-build
> +        pkgs.libtool
> +        pkgs.autoconf
> +        pkgs.automake

Additionally, it seems that this PR doesn't cross-compile via `pkgsCross`. It's an interesting issue. It seems also not to compile for aarch64 natively.
