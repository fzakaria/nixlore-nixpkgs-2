From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Mon, 12 Sep 2022 08:28:25 +0000
Message-ID: <188187.c1243391952@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1243391952
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zaethan  `/dev/shm/` is always available, but yes if the files are supposed to be available across runs or will take a lot of space is better to use a xdg folder,
Can you test if this works?, I'm not sure if libredirect resolves `~`.
 ```
 postFixup = ''
  wrapProgram $out/bin/Cemu_release \
    --set LD_PRELOAD "${pkgs.libredirect}/lib/libredirect.so" \
    --set NIX_REDIRECTS ${builtins.concatStringsSep ":" [ "$out/bin=~/.config/cemu" ]} \
    --run "mkdir -p ~/.config/cemu"
'';
```
