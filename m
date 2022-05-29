From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: Wrap once, python is optional
Date: Sun, 29 May 2022 23:38:05 +0000
Message-ID: <175089.c1140547291@nixpkgs.nixlore.dev>
In-Reply-To: <175089@nixpkgs.nixlore.dev>
References: <175089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175089#issuecomment-1140547291
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has it been studied what happens with `qbittorrent-nox` name?

Both executables are handled automatically the same way.
I've built the `guiSupport = false` version to verify for you:
```
$ find /nix/store/yb2q60j0dllc62rfyifnxgzwqml3m7r5-qbittorrent-4.4.2/bin/
/nix/store/yb2q60j0dllc62rfyifnxgzwqml3m7r5-qbittorrent-4.4.2/bin
/nix/store/yb2q60j0dllc62rfyifnxgzwqml3m7r5-qbittorrent-4.4.2/bin/qbittorrent-nox
/nix/store/yb2q60j0dllc62rfyifnxgzwqml3m7r5-qbittorrent-4.4.2/bin/.qbittorrent-nox-wrapped
$ grep python /nix/store/yb2q60j0dllc62rfyifnxgzwqml3m7r5-qbittorrent-4.4.2/bin/.qbittorrent-nox-wrapped
PATH=${PATH/':''/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin'':'/':'}
PATH='/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin'$PATH
```

So wrapped as usual including the python bits.
