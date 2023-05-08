From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Mon, 08 May 2023 18:48:18 +0000
Message-ID: <215158.rc1187776793@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.bc764f454643@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.bc764f454643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1187776793
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +in
> +if stdenv.targetPlatform.system == "aarch64-linux" then vmDerivs."linux64ARMv8"
> +else if stdenv.targetPlatform.system == "x86_64-linux" then vmDerivs."linux64x64"
> +else
> +  throw "Unsupported platform: only the following platforms are supported.
> +    - aarch64-linux
> +    - x86_64-linux
> +  "

I would prefer the content of other two files would just be inline here, using `callPackage` here makes it look more complicated than it is.
