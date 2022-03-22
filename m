From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: Delegate permissions to parent dataset if target is missing
Date: Tue, 22 Mar 2022 02:34:41 +0000
Message-ID: <138742.c1074662832@nixpkgs.nixlore.dev>
In-Reply-To: <138742@nixpkgs.nixlore.dev>
References: <138742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138742#issuecomment-1074662832
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks if you try to sync an entire pool, because `builtins.dirOf` returns `.`, which ZFS doesn't like. I think this can be fixed by only delegating to the target's parent, rather than both the source and the target. You can't target a pool root, so the target will always have a parent.
