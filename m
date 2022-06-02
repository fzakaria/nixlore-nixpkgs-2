From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/strings: add escapeSystemdArgs
Date: Thu, 02 Jun 2022 09:17:03 +0000
Message-ID: <175907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175907
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd.syntax(7) QUOTING describes systemd specific escape sequences
denoted by a backslash.

Considering cases where `ExecStart` contains words containing
backslashes, e.g. a program accepting regular expressions as arguments,
backslashes as part of the regular expression might be expanded by
systemd instead.

earlyoom(1)'s `--prefer REGEX` is a good example (over-simplified):
```
services.earlyoom.extraArgs = [
  "--prefer" (lib.escapeRegex ".electron-wrapped")
];
```

The regular expression is escaped:
```
$ systemctl cat earlyoom | grep ExecStart | cut -d= -f2
/nix/store/.../earlyoom ... --prefer \.electron-wrapped
```

But systemd still interpreted it:
```
$ journalctl -u earlyoom -p 4 -g escape -o cat
/etc/systemd/system/earlyoom.service:11: Ignoring unknown escape sequences: "\.electron-wrapped"
```

The process list confirms that systemd did not expand anything, though:
```
$ pgrep -a earlyoom
44634 /nix/store/.../earlyoom ... --prefer \.electron-wrapped
```

Provide `escapeSystemdArg` and `escapeSystemdArgs` to handle this with
self-describing code, in which it also becomes obvious that arguments
are not used in shell scripts (and thus subject to further rules) but
parsed by systemd instead -- a distinction which is practically never
made in configuration.nix(5), hence one must check themselves how to
handle arguments:
```
services.earlyoom.extraArgs = with lib.strings; [
  "--prefer" (escapeSystemdArg (escapeRegex ".electron-wrapped"))
];
```

```
$ systemctl cat earlyoom | grep ExecStart | cut -d= -f2
/nix/store/.../earlyoom ... --prefer \\.electron-wrapped
$ pgrep -a earlyoom
44697 /nix/store/.../earlyoom ... --prefer \.electron-wrapped
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175907
base-commit: 2c6e654c00a04b6786519ad4cba87b2b32351319
