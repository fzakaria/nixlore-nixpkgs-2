From: "luhuaei" <luhuaei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymupdf: add patches for nix
Date: Tue, 10 Aug 2021 12:45:31 +0000
Message-ID: <133211.rc685981558@nixpkgs.nixlore.dev>
In-Reply-To: <133211.rc685976983@nixpkgs.nixlore.dev>
References: <133211@nixpkgs.nixlore.dev> <133211.rc685976983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133211#discussion_r685981558
X-GitHub-Login: luhuaei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -1,28 +1,53 @@
> [...]
>      pname = "PyMuPDF";
>      inherit version;
> -    sha256 = "64ce58f92d9edd2631e447175fa13b4024ac3b6dce6e718e0b003c41de6f7952";
> +    sha256 = "b21e39098fbbe0fdf269fdb2d1dd25a3847bbf22785ee8903d3a5637c2d0b9d7";
>    };
>  
> -  patchPhase = ''
> +  patchFlags = [ "--binary" "--ignore-whitespace" ];

I local test found the `setup.py` is DOS type, but the patch file is `UTF-8`, so the `patch` command will failed.
