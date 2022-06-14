From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Tue, 14 Jun 2022 18:37:25 +0000
Message-ID: <173794.c1155587699@nixpkgs.nixlore.dev>
In-Reply-To: <173794@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#issuecomment-1155587699
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there's a `qdbus` path being pulled from the wrong derivation:
```
Jun 14 15:29:38 midichlorian systemd[2103]: Starting KDE Configuration Module Initialization (Phase 1)...
Jun 14 15:29:38 midichlorian systemd[2641]: plasma-kcminit-phase1.service: Failed to locate executable /nix/store/qfbzglp8qzvpwyp2pq75s1jsqgjm15sz-qtbase-5.15.3-dev/bin/qdbus: No such file or directory
Jun 14 15:29:38 midichlorian systemd[2641]: plasma-kcminit-phase1.service: Failed at step EXEC spawning /nix/store/qfbzglp8qzvpwyp2pq75s1jsqgjm15sz-qtbase-5.15.3-dev/bin/qdbus: No such file or directory
Jun 14 15:29:38 midichlorian systemd[2103]: plasma-kcminit-phase1.service: Main process exited, code=exited, status=203/EXEC
Jun 14 15:29:38 midichlorian systemd[2103]: plasma-kcminit-phase1.service: Failed with result 'exit-code'.
Jun 14 15:29:38 midichlorian systemd[2103]: Failed to start KDE Configuration Module Initialization (Phase 1).
```
