From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] override ap-normalize version with 0.1.0.1
Date: Wed, 21 Jul 2021 15:02:19 +0000
Message-ID: <130946.rc674056797@nixpkgs.nixlore.dev>
In-Reply-To: <130946.patch.3343fecc7423@nixpkgs.nixlore.dev>
References: <130946@nixpkgs.nixlore.dev> <130946.patch.3343fecc7423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130946#discussion_r674056797
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/haskell/ap-normalize/default.nix b/pkgs/development/misc/haskell/ap-normalize/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    sha256 = "0xfr00dy5qiisiwkhbmmisbv3zmfak5i8fx3b9ymxswxwvvbhjnc";
> +    rev = "ed521b63f02f1fe7d4e4ec5f8c5de2d4f76ab017";
> +    fetchSubmodules = true;
> +  };
> +  libraryHaskellDepends = [ base ];
> +  testHaskellDepends = [ base inspection-testing transformers ];
> +  description = "Self-normalizing applicative expressions";
> +  license = stdenv.lib.licenses.mit;

Try upgrading your version of `cabal2nix`, it shouldn't generate `stdenv.lib` attributes anymore (which has been deprecated).
