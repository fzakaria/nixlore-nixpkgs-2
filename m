From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] SuperSlicer 2.4.58.5 and SuperSlicer 2.5.59.2
Date: Mon, 03 Jul 2023 20:45:09 +0000
Message-ID: <225817.rc1251270863@nixpkgs.nixlore.dev>
In-Reply-To: <225817.patch.ac9ee4185b1d@nixpkgs.nixlore.dev>
References: <225817@nixpkgs.nixlore.dev> <225817.patch.ac9ee4185b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225817#discussion_r1251270863
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -55,9 +57,8 @@ let
>      postInstall = null;

Part of the `postInstall` is needed again since the `OCCTWrapper.so` is required:
```nix
postInstall = ''
  mkdir -p "$out/lib"
  mv -v $out/bin/*.* $out/lib/
'';
```
