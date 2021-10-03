From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: init at 0.95a-RC15
Date: Sun, 03 Oct 2021 00:10:28 +0000
Message-ID: <140064.rc720745349@nixpkgs.nixlore.dev>
In-Reply-To: <140064.patch.cfd7037d2a01@nixpkgs.nixlore.dev>
References: <140064@nixpkgs.nixlore.dev> <140064.patch.cfd7037d2a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140064#discussion_r720745349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
> +      --run "mkdir -p \$XDG_DATA_HOME/starsector; cd $out"
> +    ln -s $out/starsector.sh $out/bin/starsector
> +  '';
> +
> +  # it tries to run everything with relative paths, which makes it CWD dependent
> +  # also point mod, screenshot, and save directory to $XDG_DATA_HOME
> +  prePatch = ''

```suggestion
  postPatch = ''
```
If you still know from where you got this please pin point me to it so that we can fix it.
