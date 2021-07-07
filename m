From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 07 Jul 2021 00:50:55 +0000
Message-ID: <126411.rc664963759@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc664900947@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc664900947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r664963759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" "man" ];
>  
> +  patches = lib.optional (version == "2.2.6") ./0001-TargetConditionals.patch;

Thats totally true but with this the patch will most likely fail when updating and we do not forget it.
