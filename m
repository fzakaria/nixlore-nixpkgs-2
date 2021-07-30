From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: fix aarch64 build
Date: Fri, 30 Jul 2021 12:50:02 +0000
Message-ID: <132055.rc679899670@nixpkgs.nixlore.dev>
In-Reply-To: <132055.patch.2ec9af0f0e88@nixpkgs.nixlore.dev>
References: <132055@nixpkgs.nixlore.dev> <132055.patch.2ec9af0f0e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132055#discussion_r679899670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -16,6 +16,12 @@ rustPlatform.buildRustPackage rec {
>    nativeBuildInputs = [ installShellFiles ];
>    buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
>  
> +  postPatch = ''
> +    # this hard codes the compiler, which breaks the aarch64 in particular
> +    # we rather want to set the compiler ourself
> +    rm .cargo/config
> +  '';

Do you think we would want to remove this file in buildRustPackage for every package?
