From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Tue, 05 Jan 2021 13:41:29 +0000
Message-ID: <101179.rc551938024@nixpkgs.nixlore.dev>
In-Reply-To: <101179.rc511603986@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev> <101179.rc511603986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#discussion_r551938024
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/lldb/default.nix
> @@ -0,0 +1,56 @@
> +{ stdenv, fetchFromGitHub, llvmPackages_8, cmake, python3, swig, libedit, breakpointHook }:
> +
> +let
> +  version = "2018-12-06";
> +  rev = "7f0cd38dae5cd77ac58adf97896ac0f41af759fc";
> +  sha256 = "1z45wz0cfghirp2pwj6q8yqzpaafx5m7h206aj1wnqqb1k7qvwx4";
> +
> +  inherit (llvmPackages_8) llvm clang-unwrapped;

@ggreif It is refactored and now uses https://github.com/vadimcn/llvm-project/tree/codelldb/11.0.0 which is based on lldb_11
