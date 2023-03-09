From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 08:15:44 +0000
Message-ID: <209870.rc1130628422@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130628422
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -543,11 +619,15 @@ in
>            )
>          # More complicated cases
>          ++ (map (x: getOutput x (getLibc prevStage)) [ "out" "dev" "bin" ] )
> -        ++  [ /*propagated from .dev*/ linuxHeaders
> -            binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params
> +        ++  [ linuxHeaders # propagated from .dev
> +            binutils gcc gcc.cc gcc.cc.lib gcc.expand-response-params (gcc.cc.libgcc or null) (glibc.passthru.libgcc or null)

Are these `or null` needed at this point? Or we always expect them to be there?
