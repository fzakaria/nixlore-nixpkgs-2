From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime text 4: cannot save files that require sudo (gksudo and pkexec not found)
Date: Fri, 28 Apr 2023 15:26:36 +0000
Message-ID: <224074.c1527733846@nixpkgs.nixlore.dev>
In-Reply-To: <224074@nixpkgs.nixlore.dev>
References: <224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224074#issuecomment-1527733846
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your command produced an error (it matched two processes which are plugin_host subprocesses of sublime_text) so I modified it a bit:

```bash
$ for i in $(pgrep -f sublime_text); do strings "/proc/$i/environ" | rg '^PATH='; done
PATH=/run/wrappers/bin:/home/mstaff/.nix-profile/bin:/etc/profiles/per-user/mstaff/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
PATH=/run/wrappers/bin:/home/mstaff/.nix-profile/bin:/etc/profiles/per-user/mstaff/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
PATH=/run/wrappers/bin:/home/mstaff/.nix-profile/bin:/etc/profiles/per-user/mstaff/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
```

As far as I can tell there are no systemd journal messages produced when trying to save the file (running `journalctl -xe` as user before and after showed me the same messages including timestamps from before I tried saving the file).
