From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 06 Mar 2022 15:30:18 +0000
Message-ID: <152733.rc820249785@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc782051045@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc782051045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r820249785
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${xdgPaths [gtk3 gsettings-desktop-schemas self]}
> +  '' + lib.optionalString (!faacSupport) ''
> +    substituteInPlace tests/testcases/integration.py --replace \
> +      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
> +      "for encoder in ['fdkaacenc', 'avenc_aac']:"
> +  '';
> +
> +  checkPhase = ''

@jtojnar including `gvfs` as a dependency doesn't help:
```
 > nix-shell -p python3Packages.pygobject3 -p gvfs 

[nix-shell:~/work/nixpkgs]$ python
Python 3.9.6 (default, Jun 28 2021, 08:57:49) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from gi.repository import Gio
>>> Gio.file_parse_name('https://example.com/foo').get_uri()
'file:///home/jakubgs/work/nixpkgs/https:/example.com/foo'
```
So not sure how this is supposed to work.
