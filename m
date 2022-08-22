From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkmm4: skip check on darwin
Date: Mon, 22 Aug 2022 17:55:40 +0000
Message-ID: <183983.rc951738131@nixpkgs.nixlore.dev>
In-Reply-To: <183983.rc951734930@nixpkgs.nixlore.dev>
References: <183983@nixpkgs.nixlore.dev> <183983.rc951734930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183983#discussion_r951738131
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncine/default.nix b/pkgs/development/libraries/ncine/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "INSTALL_ROOT=$(out)"
> +  ] ++ optional stdenv.cc.isClang "CC=clang";
> +
> +  preInstall = "mkdir -p $out/{bin,lib,man/man1,man/man3,include/gsm}";
> +
> +  parallelBuild = false;
> +
> +  meta = with lib; {

Oh I didn't see that. Thanks for pointing this out!
