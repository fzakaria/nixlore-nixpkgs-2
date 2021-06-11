From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunar doesn't have Regular Expressions enabled in renamer.
Date: Fri, 11 Jun 2021 18:13:25 +0000
Message-ID: <126618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126618
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Thunar bulk-rename dialog doesn't support regular expressions.

**To Reproduce**
Steps to reproduce the behavior:
1. Select multiple files.
2. Right-Click → Rename.
3. Select "Search & Replace"

**Expected behavior**
The "Regular Expression" option can be checked.

**Screenshots**
![image](https://user-images.githubusercontent.com/494012/121731717-4e878280-cabf-11eb-99d3-2543612f3eac.png)

**Additional context**

This appears to be because it is not using PCRE or PCRE doesn't support UTF-8. I support it isn't being built with PCRE at all.

https://sourcegraph.com/github.com/xfce-mirror/thunar@9eb4a40a22e126846793cd6997b0132ed206302a/-/blob/plugins/thunar-sbr/thunar-sbr-replace-renamer.c?subtree=true#L190-194

**Notify maintainers**
No maintainers, @romildo touched it last.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.11pre293089.1c2986bbb80 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(kevincox): `""`
 - channels(root): `"nixos-21.11pre293089.1c2986bbb80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- xfce.thunar
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126618
