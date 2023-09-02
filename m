From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Sat, 02 Sep 2023 13:53:51 +0000
Message-ID: <171972.c1703839356@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1703839356
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, the `imagemagick` one can be solved by doing (not tested):

```nix
postPatch = ''
  substituteInPlace tools/utils/images/loading.go \
    --replace \
      'return utils.FindExe("magick")' \
      'return "${lib.getExe imagemagick}"' \
'';
```

But I'm not sure where the `ncurses` binaries comes into the picture. Anyone have any ideas?
