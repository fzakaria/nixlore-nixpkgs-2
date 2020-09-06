From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p3x-onenote: init at 2020.10.111
Date: Sun, 06 Sep 2020 14:42:34 +0000
Message-ID: <97055.rc484078512@nixpkgs.nixlore.dev>
In-Reply-To: <97055.patch.6f2086a2fd14@nixpkgs.nixlore.dev>
References: <97055@nixpkgs.nixlore.dev> <97055.patch.6f2086a2fd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97055#discussion_r484078512
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/pixmaps $out/share/licenses/${name}
> +    cp ${appimageContents}/p3x-onenote.png $out/share/pixmaps/
> +    cp ${appimageContents}/p3x-onenote.desktop $out
> +    cp ${appimageContents}/LICENSE.electron.txt $out/share/licenses/${name}/LICENSE

would also be nice to have a more stable command name, currently it's of the shame `${pname}-${version}`

```
$ tree ./results/p3x-onenote/bin/
./results/p3x-onenote/bin/
└── p3x-onenote-2020.10.111
```

```suggestion
    cp ${appimageContents}/LICENSE.electron.txt $out/share/licenses/${name}/LICENSE
    ln $out/bin/${name} $out/bin/p3x-onenote
```
