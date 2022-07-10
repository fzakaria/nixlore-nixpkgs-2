From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: upgrade faust from qt4 to qt5
Date: Sun, 10 Jul 2022 09:09:27 +0000
Message-ID: <180387.c1179688733@nixpkgs.nixlore.dev>
In-Reply-To: <180387@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387#issuecomment-1179688733
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the idea, but I couldn't get it working.
After I a few iterations I ended up with:
```nix
  wrapBinary = writeText "wrapBinary" ''
    source ${dieHook}/nix-support/setup-hook
    source ${makeBinaryWrapper}/nix-support/setup-hook
    for p in $FILES; do
      binary=$(basename --suffix=.dsp "$p")
      makeWrapper $binary $binary --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}"
    done
  '';
```
But that errors out on:
```
/nix/store/4aqk6dgyqr0h55s237yl0nvyyqf4awn6-hook/nix-support/setup-hook: line 98: main: unbound variable
<stdin>:2: error: ISO C forbids an empty translation unit [-Werror=pedantic]
cc1: all warnings being treated as errors
```
Any ideas?

Without ``source ${dieHook}/nix-support/setup-hook`` it complains about missing the function ``die``.
