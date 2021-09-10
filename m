From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: 1.54.0 -> 1.55.0
Date: Fri, 10 Sep 2021 09:54:44 +0000
Message-ID: <137198.rc706053988@nixpkgs.nixlore.dev>
In-Reply-To: <137198.rc706051376@nixpkgs.nixlore.dev>
References: <137198@nixpkgs.nixlore.dev> <137198.rc706051376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137198#discussion_r706053988
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -16,7 +17,10 @@ rustPlatform.buildRustPackage {
>    # changes hash of vendor directory otherwise
>    dontUpdateAutotoolsGnuConfigScripts = true;
>  
> -  nativeBuildInputs = [ pkg-config cmake installShellFiles makeWrapper ];
> +  nativeBuildInputs = [
> +    pkg-config cmake installShellFiles makeWrapper
> +    (lib.getDev pkgsHostHost.curl)

it makes me wonder if we shouldn't change it for cargo-c as well.
(it doesn't need to be in this PR of course).
