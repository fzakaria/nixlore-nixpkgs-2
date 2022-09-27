From: "gunnihinn" <gunnihinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] austin: init at version 3.3.0
Date: Tue, 27 Sep 2022 21:35:34 +0000
Message-ID: <162990.c1260079735@nixpkgs.nixlore.dev>
In-Reply-To: <162990@nixpkgs.nixlore.dev>
References: <162990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162990#issuecomment-1260079735
X-GitHub-Login: gunnihinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked inside `nix-shell --pure -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'` and the test doesn't pass.

I ran the test by hand on a few points in its git history and it failed every time (which is to say, the test succeeded in attaching to a process as an unprivileged user, which it is supposed to fail to do). It's late and I'm not going to debug this any further tonight, but this paragraph from the Austin readme might be relevant:

> In order to attach to an external process, Austin requires the CAP_SYS_PTRACE capability. This means that you will have to either use sudo when attaching to a running Python process or grant the CAP_SYS_PTRACE capability to the Austin binary with, e.g.
> `sudo setcap cap_sys_ptrace+ep $(which austin)`

Maybe NixOS is unusually permissive about `CAP_SYS_PTRACE`, so this test that succeeds on Ubuntu fails on NixOS?
