From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.2.4 -> 2.6.1
Date: Thu, 26 Nov 2020 17:54:12 +0000
Message-ID: <104496.rc531171344@nixpkgs.nixlore.dev>
In-Reply-To: <104496.patch.fdad84f0922f@nixpkgs.nixlore.dev>
References: <104496@nixpkgs.nixlore.dev> <104496.patch.fdad84f0922f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104496#discussion_r531171344
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tautulli/default.nix b/pkgs/servers/tautulli/default.nix
> @@ -1,54 +1,48 @@
> [...]
> +    makeWrapper $out/libexec/tautulli/Tautulli.py $out/bin/tautulli
> +    wrapPythonProgramsIn "$out/libexec/tautulli" "$pythonPath"
>  
>      # Creat backwards compatibility symlink to bin/plexpy
>      ln -s $out/bin/tautulli $out/bin/plexpy
> +  '';
> +
> +  checkPase = ''

```suggestion
  checkPhase = ''
```
