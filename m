From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Fri, 29 Dec 2023 10:39:27 +0000
Message-ID: <252015.rc1438143008@nixpkgs.nixlore.dev>
In-Reply-To: <252015.patch.3c049266e7ae@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev> <252015.patch.3c049266e7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#discussion_r1438143008
X-GitHub-Login: sternenseemann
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

I guess this is the biggest problem—such hacky workarounds have a tendency to stick which is annoying. Can you tell what changed so this broke between lldb 15 and lldb 16?
