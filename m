From: "Itaros" <Itaros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Sat, 30 Dec 2023 14:18:04 +0000
Message-ID: <252015.rc1438612108@nixpkgs.nixlore.dev>
In-Reply-To: <252015.rc1438143008@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev> <252015.rc1438143008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#discussion_r1438612108
X-GitHub-Login: Itaros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -154,6 +154,13 @@ stdenv.mkDerivation (rec {
>      ln -s $out/bin/*-vscode $out/share/vscode/extensions/llvm-org.lldb-vscode-0.1.0/bin
>    '';
>  
> +  # TODO: Hack to make dynamic linking work again. Find a better way to do this using the build-system machinery
> +  postFixup = if (stdenv.isLinux && lib.versionAtLeast release_version "16") then ''

As I noted in the PR description - I can't figure it out: whole llvm build procedure is quite... enigmatic. I understand the gravity of the hack. My reasoning is: if there is no one to figure it out in a reasonable timeframe it should be accepted as is unless there are potential issues which are unrelated and may result in fallout far bigger than completely broken LLDB.
