From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Fri, 24 Feb 2023 16:48:12 +0000
Message-ID: <217402.rc1117302005@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1116862948@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1116862948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1117302005
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xborders/default.nix b/pkgs/tools/X11/xborders/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    pycairo
> +    requests
> +    pygobject3
> +  ];
> +
> +  postPatch = ''
> +    cat >setup.py <<'EOF'

Ah alright, I was thinking one wanted to include `setup.py` as an extra source rather than just being linked in with a script. In terms of getting variable substitution working for the description, etc. I guess one can use `substituteAll`?

`setup.py` is required for `buildPythonPackage` (it fails without it), and the documentation for fixing a missing `setup.py` included shows including it in `preBuild`, which is why I had it that way originally: [Fix Missing `setup.py`](https://nixos.wiki/wiki/Packaging/Python#Fix_Missing_setup.py)
