From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git inside of a 'nix builld' sandbox is coredumping
Date: Tue, 01 Feb 2022 22:06:08 +0000
Message-ID: <157757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157757
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describe the bug

git within various nix builds seems to be core dumping.
```
[611985.006979] traps: git[2813609] general protection fault ip:4ef240 sp:7fffffff7c60 error:0 in git[405000+25c000]
[611985.341404] traps: git[2814122] general protection fault ip:4ef240 sp:7fffffff8160 error:0 in git[405000+25c000]
[611985.693819] git[2814650]: segfault at 40 ip 0000000000624809 sp 00007fffffff6f00 error 4 in git[405000+25c000]
[611985.693840] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
[611986.512956] git[2815795]: segfault at 40 ip 0000000000624809 sp 00007fffffff70c0 error 4 in git[405000+25c000]
[611986.512975] Code: e0 00 00 00 4c 89 f6 83 c3 01 e8 d2 f4 ff ff 39 5c 24 10 0f 84 80 07 00 00 49 8b 96 60 02 00 00 48 63 c3 48 8b 12 48 8b 34 c2 <8b> 4e 40 48 89 b4 24 e0 00 00 00 8d 41 6d 39 e8 0f 8e 71 ff ff ff
```
Steps To Reproduce
Steps to reproduce the behavior:

I'm not pinpointed the exact builds which are doing this. more information can be gleamed here https://github.com/NixOS/nixpkgs/issues/154938

Metadata
Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.20220103.88579ef (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(user): `"nixgl, stable-21.05.4709.88579effa7e"`
 - channels(root): `"nixos-21.11pre332093.7fad01d9d5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157757
