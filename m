From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 20 Jul 2021 14:06:32 +0000
Message-ID: <126411.rc673155784@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc673073575@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc673073575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r673155784
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" "man" ];
>  
> +  patches = lib.optional stdenv.isDarwin ./0001-TargetConditionals.patch;

It shouldn't affect it though, since it's guarded by an `ifdef`.
