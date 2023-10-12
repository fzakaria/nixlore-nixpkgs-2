From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable more hardening options
Date: Thu, 12 Oct 2023 23:55:52 +0000
Message-ID: <260751.rc1357571983@nixpkgs.nixlore.dev>
In-Reply-To: <260751.rc1357312429@nixpkgs.nixlore.dev>
References: <260751@nixpkgs.nixlore.dev> <260751.rc1357312429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260751#discussion_r1357571983
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  hardeningEnable = [ "pie" ];
> +  hardeningEnable = [ "fortify" "stackprotector" "pie" "relro" "bindnow" ];

By grepping for `hardeningEnable` the only settings of it are to either enable `pie` or in `pkgs/test/cc-wrapper/hardening.nix`.
So I think we prefer a single list of hardening flags to be able to change the flags for all platforms at once in case one platform has a broken hardening.
