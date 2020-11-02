From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piglit: init at unstable-2020-10-28
Date: Mon, 02 Nov 2020 17:55:43 +0000
Message-ID: <101941.rc516156033@nixpkgs.nixlore.dev>
In-Reply-To: <101941.patch.2907f280d3d9@nixpkgs.nixlore.dev>
References: <101941@nixpkgs.nixlore.dev> <101941.patch.2907f280d3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101941#discussion_r516156033
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/piglit/default.nix b/pkgs/tools/graphics/piglit/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --replace 'script_basename_noext = os.path.splitext(os.path.basename(__file__))[0]' 'script_basename_noext = "piglit"'
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/piglit \
> +      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ libGL libglvnd ]} \
> +      --prefix PATH : "${waffle}/bin" \
> +      --prefix PYTHONPATH : "$PYTHONPATH"

```suggestion
```

Remove. This is not necessary anymore with the change above, since the Python interpreter that wraps the modules will be picked up.
