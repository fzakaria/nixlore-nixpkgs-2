From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 20 Feb 2022 21:38:53 +0000
Message-ID: <160972.c1046326148@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1046326148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm almost finished with a full rebuild (from the bootstrap tarball) of this PR plus  #160967 plus #161017 plus `systemdSupport=false` on top of 65c8149cb14200c172782ede4219f53ee1d751dd.

Edit: build has completed.  No systemd:

```
$ nix-store -q --requisites /nix/store/8rjny00n6rcbg1lb0x484lzbpw53k9ay-sway-unwrapped-1.7.drv | grep systemd
/nix/store/c8n9kcdddp9np665xz6ri61b383nxvz8-move-systemd-user-units.sh
```

I did have to turn off `doCheck` and `doInstallCheck` in `libredirect` and `openssh`, but I'm quite certain that those are unrelated regressions in `master`.  Those packages certainly don't depend on `swaywm` or `ffmpeg` so my PRs can't possibly have broken their tests.
