From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: 1.4.9 -> 1.4.10
Date: Fri, 11 Mar 2022 17:02:47 +0000
Message-ID: <163610.c1065306568@nixpkgs.nixlore.dev>
In-Reply-To: <163610@nixpkgs.nixlore.dev>
References: <163610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163610#issuecomment-1065306568
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR is actually not working. At least not under x86_64-darwin.
I got confused with the tooling. Sorry for the noise.

`nix log /nix/store/9hdp31i1i8zk8c445jlf848vrpv536ga-sngrep-1.4.10.drv` gives:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/9pmxq9fj77snwnh0pfyb0prh0qhrng1q-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/p55bk9rkdca6s5bw5vq68j3y7ahzb4vf-ncurses-6.3.patch
patching file src/curses/ui_call_flow.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/curses/ui_call_flow.c.rej
patching file src/curses/ui_manager.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/curses/ui_manager.c.rej
patching file src/curses/ui_msg_diff.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/curses/ui_msg_diff.c.rej
```

I'll rework the changes and update the PR before further testing should take place.
