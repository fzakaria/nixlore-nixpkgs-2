From: "paulhersch" <paulhersch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (22.11) openrazer module doesn't make user service available
Date: Sun, 02 Apr 2023 14:13:11 +0000
Message-ID: <224371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224371
X-GitHub-Login: paulhersch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The service file for the openrazer-daemon.service is created (checked via `ls /nix/store`), but not executed. It can also not be found by `systemctl`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `hardware.openrazer.enable = true` in config

I really don't know what else could lead to this behaviour

### Expected behavior
- daemon is started on graphical-session.target
- i can start, stop, ... the daemon via `systemctl --user ...`

### Additional context
```
$ systemctl --user status openrazer-daemon.service
Unit openrazer-daemon.service could not be found.
```
When i manually copy the exec line from the service file that is being created, i can start the daemon (which also indicates that the daemon is not started by sysd, as you would get "unable to lock on the pidfile" otherwise.

~~Please tell me if something like this was fixed some time ago, as i have last updated my systems flake.lock one month ago (updates always take ages due to my network connection).~~
EDIT: updated to latest 22.11 revision, problem persists

whats weird, is that all other user services that i am aware of seem to be functioning properly, openrazer is the only bad fruit here

### Metadata
(Flake system, no channels)
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 22.11 (Raccoon), 22.11.20230307.a7cc819`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224371
