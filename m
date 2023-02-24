From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Fri, 24 Feb 2023 11:31:21 +0000
Message-ID: <217402.rc1116862948@nixpkgs.nixlore.dev>
In-Reply-To: <217402.patch.3d173e9635eb@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.patch.3d173e9635eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1116862948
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

Why is this file needed to begin with?

I would ask if how the other distros are packaging this, but I have found none.

Supposing the file is needed:

1. Open a shell;
2. `cd local-nixpkgs-directory/pkgs/tools/X11/xborders`;
3. `nano config.py` -- insert contents to it as needed
4. `nano default.nix` -- insert something like

```nix
postPatch = ''
  ln -s ${./setup.py} setup.py
'';
```
