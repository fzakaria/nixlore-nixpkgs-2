From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [reverted] python2 and python3: reproducible builds
Date: Fri, 01 Jan 2021 13:47:20 +0000
Message-ID: <107965.rc550770113@nixpkgs.nixlore.dev>
In-Reply-To: <107965.patch.8883f85d4bc3@nixpkgs.nixlore.dev>
References: <107965@nixpkgs.nixlore.dev> <107965.patch.8883f85d4bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107965#discussion_r550770113
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -36,12 +39,26 @@ assert x11Support -> tcl != null
>                    && xlibsWrapper != null
>                    && libX11 != null;
>  
> +assert stdenv.lib.assertMsg (enableOptimizations -> (!stdenv.isDarwin))

its actually clang that is the issue https://github.com/NixOS/nixpkgs/pull/103715
