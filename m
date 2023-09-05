From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbs: init at 1.0.0
Date: Tue, 05 Sep 2023 12:38:55 +0000
Message-ID: <253403.rc1315836976@nixpkgs.nixlore.dev>
In-Reply-To: <253403.patch.8bc7bc50cb96@nixpkgs.nixlore.dev>
References: <253403@nixpkgs.nixlore.dev> <253403.patch.8bc7bc50cb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253403#discussion_r1315836976
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sbs/default.nix b/pkgs/tools/X11/sbs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = [ imlib2 libX11 libXinerama ];
> +
> +  buildPhase = ''
> +    mkdir -p $out/bin
> +    make ${pname}
> +    mv ${pname} $out/bin/.
> +  '';

```suggestion
```
Looking at the Makefile, this should not be needed. 
The build phase calls `make` per default (i.e. `make all`?). 
Creating `$out` and installing the binary should be done in the `InstallPhase`, but that happens automatically, since the default is to call `make install`.
