From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orc: disable failing test suite on armv7l
Date: Sun, 29 Aug 2021 06:36:55 +0000
Message-ID: <136081.rc697965609@nixpkgs.nixlore.dev>
In-Reply-To: <136081.rc697964934@nixpkgs.nixlore.dev>
References: <136081@nixpkgs.nixlore.dev> <136081.rc697964934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136081#discussion_r697965609
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/orc/default.nix b/pkgs/development/compilers/orc/default.nix
> @@ -12,6 +12,11 @@ in stdenv.mkDerivation rec {
>      sha256 = "1w0qmyj3v9sb2g7ff39pp38b9850y9hyy0bag26ifrby5f7ksvm6";
>    };
>  
> +  patchPhase = lib.optionalString stdenv.isAarch32 ''

Done, moved to postPatch.
