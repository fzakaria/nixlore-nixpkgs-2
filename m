From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: fails to find libGLESv2.so.2, which causes gpu acceleration to be disabled
Date: Wed, 09 Aug 2023 15:00:45 +0000
Message-ID: <243372.c1671580781@nixpkgs.nixlore.dev>
In-Reply-To: <243372@nixpkgs.nixlore.dev>
References: <243372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243372#issuecomment-1671580781
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still broken for me:

```
Failed to load GLES library: /nix/store/pj28fgr2jj4wn5az6x26px6dsbgc09p7-vscodium-1.80.2.23209/lib/vscode/libGLESv2.so
```

In fact, that file is missing. `libGLESv2.so.2` is missing too. As expected, due to last PR merged.

I can confirm that the wrapper script contains:

```
LD_LIBRARY_PATH=${LD_LIBRARY_PATH:+':'$LD_LIBRARY_PATH':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH/':''/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib'':'/':'}
LD_LIBRARY_PATH='/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib'$LD_LIBRARY_PATH
LD_LIBRARY_PATH=${LD_LIBRARY_PATH#':'}
LD_LIBRARY_PATH=${LD_LIBRARY_PATH%':'}
export LD_LIBRARY_PATH
```

So what gives? How did this work for others but not me?
