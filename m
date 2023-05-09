From: "heinwol" <heinwol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clipboard-jh package: Opening libcbx11.so to look for setX11Clipboard failed, aborting operation
Date: Tue, 09 May 2023 18:37:30 +0000
Message-ID: <229659.c1540689712@nixpkgs.nixlore.dev>
In-Reply-To: <229659@nixpkgs.nixlore.dev>
References: <229659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229659#issuecomment-1540689712
X-GitHub-Login: heinwol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, adding the following to the derivation fixes the issue:
```nix
postFixup = ''
  patchelf $out/bin/cb --add-rpath $out/lib
'';
```

Now when I think about it: maybe this problem occurs only with the `Debug` target. I thought there were an issue with `'MinSizeRel'` (the one in the package) but it's completely unrelated to this problem. If no one actually wants to run `Debug`, there's no issue at all, at least that's my guess.
