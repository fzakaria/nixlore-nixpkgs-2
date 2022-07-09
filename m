From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: fix bug with qt build
Date: Sat, 09 Jul 2022 23:18:53 +0000
Message-ID: <180565.rc917318020@nixpkgs.nixlore.dev>
In-Reply-To: <180565.rc917316813@nixpkgs.nixlore.dev>
References: <180565@nixpkgs.nixlore.dev> <180565.rc917316813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180565#discussion_r917318020
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -31,6 +33,10 @@ python3.pkgs.buildPythonApplication rec {
>      tabulate
>    ]);
>  
> +  preFixup = ''
> +    wrapQtApp "$out/bin/anime" --prefix PATH : ${lib.makeBinPath propagatedBuildInputs}
> +  '';

Without `preFixup` I got:

```sh
$ ./result/bin/anime gui
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

That's also why this was packaged with `doCheck = false;`, QT environment doesn't seem to function without those "workarounds".
