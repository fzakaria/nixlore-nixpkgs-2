From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] collectd: disable xen plugin after xen was marked as insecure.
Date: Sat, 05 Feb 2022 12:56:58 +0000
Message-ID: <157292.c1030619919@nixpkgs.nixlore.dev>
In-Reply-To: <157292@nixpkgs.nixlore.dev>
References: <157292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157292#issuecomment-1030619919
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien:

Two things, first it seems xen *is* marked as insecure on unstable (so we should fix that there first and then backport to release-21.11):

```
$ git checkout nixpkgs-unstable && git pull
[...]
$ nix-build ./nixos/tests/collectd.nix
error: Package ‘xen-4.10.4’ in /home/bf/nixpkgs/pkgs/applications/virtualization/xen/generic.nix:248 is marked as insecure, refusing to evaluate.
[...]
```

And secondly, when not backporting, please add a comment in the git commit message about that, not just here in a github thread. (This is a moot point now that we've established that all commits in this PR should be `git cherry-pick -x`ed.)
