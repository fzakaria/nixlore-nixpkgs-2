From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Mon, 15 Jul 2024 02:18:24 +0000
Message-ID: <220204.rc1677263543@nixpkgs.nixlore.dev>
In-Reply-To: <220204.patch.10af55134640@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.patch.10af55134640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1677263543
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -180,14 +195,14 @@ let
>        pushd out/Release/obj.target
>        find . -path "./torque_*/**/*.o" -or -path "./v8*/**/*.o" | sort -u >files
>        ${if stdenv.buildPlatform.isGnu then ''
> -        ar -cqs $libv8/lib/libv8.a @files
> +        $AR -cqs $libv8/lib/libv8.a @files

Hm, I’m not sure why this line is conditional. I thought Nixpkgs bintools wrapper handled response files, but maybe that’s not the case here for some reason? I’ll have to double-check that.
