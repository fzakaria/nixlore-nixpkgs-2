From: "Klemens Nanni" <klemens@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings: add escapeSystemdArgs
Date: Thu, 02 Jun 2022 09:17:04 +0000
Message-ID: <175907.patch.f968f9b9ed50@nixpkgs.nixlore.dev>
In-Reply-To: <175907@nixpkgs.nixlore.dev>
References: <175907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175907/commits/f968f9b9ed502053496cae4cbf05e9216756bfe0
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
 lib/default.nix |  1 +
 lib/strings.nix | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 791eba8a9301..a26e04bbdb89 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -97,6 +97,7 @@ let
       hasInfix hasPrefix hasSuffix stringToCharacters stringAsChars escape
       escapeShellArg escapeShellArgs isValidPosixName toShellVar toShellVars
       escapeRegex escapeXML replaceChars lowerChars
+      escapeSystemdArg escapeSystemdArgs
       upperChars toLower toUpper addContextFrom splitString
       removePrefix removeSuffix versionOlder versionAtLeast
       getName getVersion
diff --git a/lib/strings.nix b/lib/strings.nix
index 295d98900e99..b5017719e3e5 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -405,6 +405,26 @@ rec {
   */
   escapeRegex = escape (stringToCharacters "\\[{()^$?*+|.");
 
+  /* Escape argument as per systemd.syntax(7) to be safely used in systemd units.
+
+     Type: escapeSystemdArg :: string -> string
+
+     Example:
+       escapeSystemdArg "--regex=foo\.bar"
+       => "--regex=foo\\.bar"
+  */
+  escapeSystemdArg = escape ["\\"];
+
+  /* Escape all arguments as per systemd.syntax(7) to be safely used in systemd units.
+
+     Type: escapeSystemdArgs :: [string] -> string
+
+     Example:
+       escapeSystemdArg ["--regex" "foo\.bar"]
+       => "--regex foo\\.bar"
+  */
+  escapeSystemdArgs = concatMapStringsSep " " escapeSystemdArg;
+
   /* Quotes a string if it can't be used as an identifier directly.
 
      Type: string -> string
