From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Buck built with wrong JDK version
Date: Sat, 24 Apr 2021 18:08:45 +0000
Message-ID: <120557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120557
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buck build system is packaged with the wrong JDK it seems
```
% buck
Error: A JNI error has occurred, please check your installation and try again
Exception in thread "main" java.lang.Error: java.lang.NullPointerException
	at java.base/java.nio.file.FileSystems$DefaultFileSystemHolder.getDefaultProvider(FileSystems.java:133)
	< snip >
	... 34 more
You're using Java 11, but Buck requires Java 8.
```
# Additional context

PR #119247 introduced a bump in JDK version, see (https://github.com/NixOS/nixpkgs/pull/119247#pullrequestreview-642420243).

@jonringer @marsam @jgertm

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120557
