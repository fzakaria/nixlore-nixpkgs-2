From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: Add support for darwin platforms
Date: Fri, 12 Nov 2021 16:44:17 +0000
Message-ID: <145552.rc748434567@nixpkgs.nixlore.dev>
In-Reply-To: <145552.rc748123762@nixpkgs.nixlore.dev>
References: <145552@nixpkgs.nixlore.dev> <145552.rc748123762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145552#discussion_r748434567
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
> @@ -59,7 +66,11 @@ stdenv.mkDerivation rec {
>    makeFlags = [
>      "GITTAP=${version}"
>      "RANLIB=${stdenv.cc.bintools.bintools}/bin/${stdenv.cc.bintools.targetPrefix}ranlib"
> +  ] ++ lib.optionals stdenv.isDarwin [

This would potentially also help with cross compiling.
