From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Sun, 11 Sep 2022 22:07:25 +0000
Message-ID: <188187.c1243052456@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1243052456
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the libredirect gave me a build that starts up without copying stuff around. The question then becomes where to redirect to. For testing I just used some temporary scratch storage I have, but that's not an option.

```bash
postFixup = ''
  wrapProgram $out/bin/Cemu_release \
    --set LD_PRELOAD "${pkgs.libredirect}/lib/libredirect.so" \
    --set NIX_REDIRECTS ${builtins.concatStringsSep ":" [ "$out/bin=/mnt/RamDisk" ]}
'';
```

I'll experiment a bit more with this tomorrow. But I guess I can't just put ${HOME}/... or some xdg variable there directly.

One would also have to make sure the directory exists since I dont think cemu tries to create it. For that, it should be possible to wrap cemu in a script (maybe makeWrapper? Never used that before) that just calls mkdir -p if the path does not exist, but at this point I'm just guessing. 
If we put this in a script though, we could also use that script to populate NIX_REDIRECTS with $HOME/.config/cemu-emulator or something like this (xdg?).
