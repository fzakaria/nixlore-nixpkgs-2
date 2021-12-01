From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Repeated permission prompts when accessing sensitive locations in iTerm 2
Date: Wed, 01 Dec 2021 23:47:55 +0000
Message-ID: <148222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148222
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While running iTerm 2 installed from Nix, macOS shows permission prompts whenever you do anything in a sensitive location such as `~/Documents`. I don’t think this is an iTerm issue but rather a a code-signing issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install iTerm2
2. Open iTerm2
3. `cd ~/Documents`

### Expected behavior
macOS prompts at most once to access the location. Instead, it prompts whenever you do anything. This is particularly problematic with shells like fish that do in-line completion because you get prompted for every character you type.

### Additional context
The problem seems to be that the Identifier in the signature does not match the CFBundleIdentifier in the app’s Info.plist. According to the system man page for `codesign`, the identifier defaults to the binary’s name, which doesn’t seem right for app bundles. This is what it looks like by default after a fresh build using `/usr/bin/codesign -dv iTerm.app`.

```
Executable=/Users/reckenrode/backup/iTerm.app/Contents/MacOS/iTerm2
Identifier=iTerm2
Format=app bundle with Mach-O universal (x86_64 arm64)
CodeDirectory v=20400 size=174239 flags=0x20002(adhoc,linker-signed) hashes=5442+0 location=embedded
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements=none
```

This is what I get when I do `codesign -f -s - -i com.googlecode.iterm2 iTerm.app/Contents/MacOS/iTerm2` using `codesign` from sigtools. After doing this, I get prompted only the first time I enter a sensitive location.

```
Executable=/Users/reckenrode/backup/iTerm.app/Contents/MacOS/iTerm2
Identifier=com.googlecode.iterm2
Format=app bundle with Mach-O universal (x86_64 arm64)
CodeDirectory v=20400 size=174318 flags=0x2(adhoc) hashes=5442+2 location=embedded
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements count=0 size=12
```

### Notify maintainers
@thefloweringash 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
reckenrode@dyrstelice ~/Documents> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: iterm2 but possibly darwin.signingTools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148222
