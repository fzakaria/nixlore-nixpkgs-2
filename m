From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imagemagick is missing ghostscript dependency: sh: gs: command not found
Date: Tue, 15 Mar 2022 23:43:31 +0000
Message-ID: <138638.c1068569761@nixpkgs.nixlore.dev>
In-Reply-To: <138638@nixpkgs.nixlore.dev>
References: <138638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138638#issuecomment-1068569761
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran across this myself. #16454 suggests `imagemagickBig` and indeed it appears that this is [precisely](https://github.com/NixOS/nixpkgs/blob/81f5b97a326b597e523dd3490d1af50400e4d001/pkgs/top-level/all-packages.nix#L26769-L26771) the purpose of that package:

```
imagemagick = lowPrio (imagemagickBig.override {
  ghostscript = null;
});
```

```console
$ nix-shell --packages 'imagemagick' --run 'convert example.{pdf,png}'
sh: line 1: gs: command not found
convert: FailedToExecuteCommand `'gs' […]
convert: no images defined `example.png' @ error/convert.c/ConvertImageCommand/3325.

$ nix-shell --packages 'imagemagickBig' --run 'convert example.{pdf,png}' && ls *.png
example.png
```
