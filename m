From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clightning 23.08 clnrest patch
Date: Thu, 07 Sep 2023 07:52:36 +0000
Message-ID: <253539.r1614799956@nixpkgs.nixlore.dev>
In-Reply-To: <253539@nixpkgs.nixlore.dev>
References: <253539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253539#pullrequestreview-1614799956
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that this PR makes the [nix-bitcoin](https://github.com/fort-nix/nix-bitcoin) test suite pass.

With just #253310, clightning shuts itself down:

```
systemd[1]: Starting clightning.service...
lightningd[21903]: /usr/bin/env: 'python3': No such file or directory
lightningd[21883]: INFO    plugin-clnrest.py: Killing plugin: exited before replying to getmanifest
lightningd[21883]: **BROKEN** plugin-clnrest.py: Plugin marked as important, shutting down lightningd!
```

With this PR, the clnrest plugin is disabled at runtime:

```
INFO    plugin-clnrest.py: Killing plugin: disabled itself: No module named 'gunicorn'
```

Reviewed-by: jonasnick <jonasnick@users.noreply.github.com>
