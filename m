From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 09:26:34 +0000
Message-ID: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently wondered why downloading jdk is taking ages with my current internet connection.

I found out that NixOS cache size is about 700MB. Adoptopenjdk releases are about 330MB.

The biggest difference in size is `java.base.jmod` with about 200MB. I extracted that module with `jmod extract` and found out that `libjvm.so` is about 200MB bigger.

I suspect that `libjvm.so` contains debug information. But recompiling openjdk with `--with-native-debug-symbols=none` does not solve that package size issue.

**Notify maintainers**
@edwtjo @NeQuissimus @svalaskevicius @Mic92 

**Metadata**
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.8, NixOS, 21.03pre252083.2deeb58f494 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre252083.2deeb58f494, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - openjdk11
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104038
