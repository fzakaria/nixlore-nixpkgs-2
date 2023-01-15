From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.x264: fix build
Date: Sun, 15 Jan 2023 23:24:53 +0000
Message-ID: <210983.rc1070711840@nixpkgs.nixlore.dev>
In-Reply-To: <210983.patch.90dcf0de6c4f@nixpkgs.nixlore.dev>
References: <210983@nixpkgs.nixlore.dev> <210983.patch.90dcf0de6c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210983#discussion_r1070711840
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
> @@ -34,6 +34,10 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" ];
>  
> +  STRINGS = if stdenv.hostPlatform.useLLVM or false

Hm, smells like we would need a `stdenv.bintools.isLLVM or false` of some kind…
