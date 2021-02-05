From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: win-spice broken on unstable
Date: Fri, 05 Feb 2021 11:29:26 +0000
Message-ID: <112015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112015
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The win-spice package fails to build on unstable.

It looks like the builder expects user input to resolve a file conflict, which it never receives.

```
Extracting archive: /nix/store/lzqncmrw35141kw7lzymlx9nhg1gl5qi-vdagent_0_7_3_x86.zip
--
Path = /nix/store/lzqncmrw35141kw7lzymlx9nhg1gl5qi-vdagent_0_7_3_x86.zip
Type = zip
Physical Size = 365041


Would you like to replace the existing file:
  Path:     ./vdagent_0_7_3_x86/vdservice.exe
  Size:     0 bytes
  Modified: 2021-02-05 11:17:11
with the file from archive:
  Path:     vdagent_0_7_3_x86/vdservice.exe
  Size:     118272 bytes (116 KiB)
  Modified: 2015-03-29 12:23:29
? (Y)es / (N)o / (A)lways / (S)kip all / A(u)to rename all / (Q)uit?

ERROR:
Unexpected end of input stream
builder for '/nix/store/k7h7wgdqn8azg3l39h57yigf1hzjsna0-win-spice-0.11.drv' failed with exit code 2
error: build of '/nix/store/k7h7wgdqn8azg3l39h57yigf1hzjsna0-win-spice-0.11.drv' failed

```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.91, NixOS, 21.03pre267812.7cbec40a095 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre267812.7cbec40a095"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112015
