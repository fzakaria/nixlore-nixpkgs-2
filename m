From: "Ninja3047" <Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Sun, 24 Sep 2023 13:32:28 +0000
Message-ID: <252015.rc1335178732@nixpkgs.nixlore.dev>
In-Reply-To: <252015.patch.3c049266e7ae@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev> <252015.patch.3c049266e7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#discussion_r1335178732
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -160,6 +160,9 @@ stdenv.mkDerivation (rec {
>      ln -s $out/bin/${if (lib.versionOlder release_version "12") then "llvm-vscode" else "lldb-vscode"} $out/share/vscode/extensions/llvm-org.lldb-vscode-0.1.0/bin
>    '';
>  
> +  # TODO: Hack to make dynamic linking work again. Find a better way to do this using the build-system machinery
> +  postFixup = if (stdenv.isLinux && lib.versionAtLeast release_version "16") then "patchelf --add-rpath ${libclang.lib}/lib $out/bin/.lldb-wrapped" else null;

this needs to also patch `lldb-server`, `lldb-instr`, `lldb-argdumper`, `lldb-vscode` and potentially others
