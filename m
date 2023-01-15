From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.x264: fix build
Date: Sun, 15 Jan 2023 23:33:03 +0000
Message-ID: <210983.rc1070713545@nixpkgs.nixlore.dev>
In-Reply-To: <210983.rc1070711840@nixpkgs.nixlore.dev>
References: <210983@nixpkgs.nixlore.dev> <210983.rc1070711840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210983#discussion_r1070713545
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
> @@ -34,6 +34,10 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" ];
>  
> +  STRINGS = if stdenv.hostPlatform.useLLVM or false

I guess LLVM bintools and GCC could be mixed, but would anyone actually do that? You're probably right, though, it's something that should be done for posterity if nothing else.
