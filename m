From: "ari-becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio: Unable to load library 'e2p'
Date: Tue, 03 May 2022 06:23:13 +0000
Message-ID: <171355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171355
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Starting `android-studio` results in:

```
2022-05-03 04:47:25,050 [   3829]   WARN - openapi.util.io.FileSystemUtil - Unable to load library 'e2p':
libe2p.so: cannot open shared object file: No such file or directory
libe2p.so: cannot open shared object file: No such file or directory
Native library (linux-x86-64/libe2p.so) not found in resource path (/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/bootstrap.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/util.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/jdom.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/log4j.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/jna.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/jre/lib/tools.jar) 
java.lang.UnsatisfiedLinkError: Unable to load library 'e2p':
libe2p.so: cannot open shared object file: No such file or directory
libe2p.so: cannot open shared object file: No such file or directory
Native library (linux-x86-64/libe2p.so) not found in resource path (/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/bootstrap.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/util.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/jdom.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/log4j.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/lib/jna.jar:/nix/store/9pdlcs9jjf7n9x249ybzzcg3v0kjnqzy-android-studio-stable-2021.1.1.23-unwrapped/jre/lib/tools.jar)
	at com.sun.jna.NativeLibrary.loadLibrary(NativeLibrary.java:301)
	at com.sun.jna.NativeLibrary.getInstance(NativeLibrary.java:461)
...
```

### Steps To Reproduce
1. Start `android-studio` from a terminal

### Expected behavior
No such error

### Screenshots
N/A

### Additional context
Upstream JetBrains editors added `libe2p.so` as a dependency, and was already fixed for common JetBrains editors. See:
https://github.com/NixOS/nixpkgs/issues/119618
and the fix:
https://github.com/NixOS/nixpkgs/pull/134616

Fixing this issue should be a simple matter of adding the `e2fsprogs` dependency.

### Notify maintainers
I'm not sure who is maintaining this? The derivation just says `with maintainers:` and I'm not sure from where it's coming from.
Based on Git history: @alapshin 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(ari): `""`
 - channels(root): `"home-manager-21.11, nixos-21.11.337114.9887f024766"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171355
