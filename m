From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkyml: init at 1.4.3
Date: Sat, 29 May 2021 00:23:29 +0000
Message-ID: <122958.rc641863030@nixpkgs.nixlore.dev>
In-Reply-To: <122958.rc634184325@nixpkgs.nixlore.dev>
References: <122958@nixpkgs.nixlore.dev> <122958.rc634184325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122958#discussion_r641863030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkyml/default.nix b/pkgs/tools/misc/bkyml/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --replace "use_pyscaffold=True"  ""
> +    substituteInPlace src/bkyml/skeleton.py --replace \
> +        "from bkyml import __version__" \
> +        "__version__ = \"${version}\""
> +  '';
> +
> +  # Don't run tests because they are broken when run within
> +  # buildPythonApplication for reasons I don't quite understand.

I don't have any idea. I think upstream is just to old for our current pytest version. I think we can ignore tests here with a comment.
