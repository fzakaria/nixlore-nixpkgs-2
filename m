From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdirsyncer: 0.16.7 -> 0.16.8
Date: Thu, 02 Jul 2020 13:20:43 +0000
Message-ID: <91918.c653001728@nixpkgs.nixlore.dev>
In-Reply-To: <91918@nixpkgs.nixlore.dev>
References: <91918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91918#issuecomment-653001728
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, checking out the PR and running `nix-build` works fine:
```
❯ git log
commit 0a8e6ae5093552a471c8e1027227d7d3988424b7 (HEAD -> vdirsyncer, refs/nixpkgs-review/1)
Author: Damien Cassou <damien@cassou.me>
Date:   Wed Jul 1 09:15:51 2020 +0200

    vdirsyncer: 0.16.7 -> 0.16.8

…
```
```
❯ nix-build -A vdirsyncerStable --keep-failed -I .
/nix/store/i0s6mhrfhwiswgvax6zi2jl0mj9728cm-python3.8-vdirsyncer-0.16.8
```
But `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 91918"` still fails. Apparently it tries to build `vdirsyncerStable` wtih Python 3.7, maybe that's the issue?
