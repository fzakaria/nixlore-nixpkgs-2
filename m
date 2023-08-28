From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperfine: add runtime dependency on bash.out
Date: Mon, 28 Aug 2023 22:41:29 +0000
Message-ID: <197531.rc1308026780@nixpkgs.nixlore.dev>
In-Reply-To: <197531.patch.aa050358f457@nixpkgs.nixlore.dev>
References: <197531@nixpkgs.nixlore.dev> <197531.patch.aa050358f457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197531#discussion_r1308026780
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyperfine/default.nix b/pkgs/tools/misc/hyperfine/default.nix
> @@ -19,6 +20,10 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>    buildInputs = lib.optional stdenv.isDarwin Security;
> +  propagatedBuildInputs = [
> +    # hyperfine uses 'sh -c' which gets symlinked as alias for bash by this derivation

Using propagatedBuildInputs here is wrong, would it be possible to patch the path in src?
