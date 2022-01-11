From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Tue, 11 Jan 2022 21:36:29 +0000
Message-ID: <152733.rc782543245@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc782051045@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc782051045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r782543245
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

Yeah, there's something wrong with it alright...
```
 > nix-shell -p gobject-introspection
[nix-shell:~]$ python
Python 3.8.12 (default, Aug 30 2021, 16:42:10) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from gi.repository import Gio
>>> Gio.file_parse_name('https://example.com/foo').get_uri()
'file:///home/jakubgs/https:/example.com/foo'
>>> 
```
