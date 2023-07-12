From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avidemux startup error, missing library (libADM_coreVideoCodec6.so)
Date: Wed, 12 Jul 2023 06:27:10 +0000
Message-ID: <239424.c1631923204@nixpkgs.nixlore.dev>
In-Reply-To: <239424@nixpkgs.nixlore.dev>
References: <239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1631923204
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm so sorry for my https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1611761675 whilte this seems to work, but I forgot that I've wrapped avidemux with firejail. 🙄

So the workarounds from https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1611540248 and https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1629630745 working for me, too (without firejail wrap).

For those who're interested in the firejail-wrap, the following works for me:
```
firejail = {
  enable = true;
  wrappedBinaries = {
    "avidemux" = {
      executable = "${lib.getBin pkgs.avidemux}/bin/avidemux";
      extraArgs = [ "--env=QT_QPA_PLATFORM=xcb" "--env=LD_LIBRARY_PATH=${lib.getLib pkgs.avidemux}/lib"]
    };
  };
};
```
Very big thanks to all of you 🥰
