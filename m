From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Sun, 25 Oct 2020 19:32:40 +0000
Message-ID: <101179.rc511638660@nixpkgs.nixlore.dev>
In-Reply-To: <101179.rc511603986@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev> <101179.rc511603986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#discussion_r511638660
X-GitHub-Login: ggreif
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

Okay. If this builds and works (i.e. debugs well the Rust code) then let's get it merged soon. Then we can iterate.
I was able to swap in an `lldb_10` from the Rust repo (with modifications), so this shouldn't be too hard.
