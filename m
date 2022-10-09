From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: automatically check the generated systemd units ? (aka run "systemd-analyze")
Date: Sun, 09 Oct 2022 21:38:03 +0000
Message-ID: <195288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195288
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've been working several times on systemd units lately and I have the tendency to make mistakes and write wrong units.
I discover those only at runtime which slows down my dev iteration.
Would it make sense to run 
```
systemd-analyze verify foobar.service
```
in makeUnit (nixos/lib/systemd-lib.nix) ?

I will try locally
```
diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 779dadece58..3597ef85cc4 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -20,12 +20,14 @@ in rec {
       pkgs.runCommand "unit-${mkPathSafeName name}"
         { preferLocalBuild = true;
           allowSubstitutes = false;
+          buildInputs = [ systemd ];
           inherit (unit) text;
         }
         ''
           name=${shellEscape name}
           mkdir -p "$out/$(dirname "$name")"
           echo -n "$text" > "$out/$name"
+          systemd-analyze verify "$out/$name"
         ''
     else
       pkgs.runCommand "unit-${mkPathSafeName name}-disabled"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195288
