From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig build run` fails on auto-generated starter code
Date: Sun, 24 Jul 2022 09:36:11 +0000
Message-ID: <182416.c1193281716@nixpkgs.nixlore.dev>
In-Reply-To: <182416@nixpkgs.nixlore.dev>
References: <182416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182416#issuecomment-1193281716
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't reproduce on x86-64 darwin. Does anyone have the same problem on NixOS?

```bash
$ nix-shell -p zig -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f4a4245e55660d0a590c17bab40ed08a1d010787.tar.gz
$ zig init-exe
$ zig build run
info: All your codebase are belong to us.
```

My environment:
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(aiotter): `"darwin, home-manager, nixpkgs-unstable"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
