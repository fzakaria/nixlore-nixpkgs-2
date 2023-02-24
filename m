From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Fri, 24 Feb 2023 21:03:41 +0000
Message-ID: <217402.rc1117644943@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1116862948@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1116862948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1117644943
X-GitHub-Login: AndersonTorres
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

Understood, but not much.

The arguments and example from the wiki are cogent but they lack elegance.
It is better to create a separate file `setup.py` and move it instead of embedding it in a heredoc in a shell script.

The benefits are obvious: syntax highlighting, more accurate error report from Python interpreter, more amenable to be upstreamed in the future.

About using `substituteAll`, I believe this is unneeded and ugly. There is no gain in parameterizing each single attribute - except maybe `version` that changes every release.
