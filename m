From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd.statHook: init
Date: Thu, 15 Apr 2021 04:13:39 +0000
Message-ID: <119507.c820081355@nixpkgs.nixlore.dev>
In-Reply-To: <119507@nixpkgs.nixlore.dev>
References: <119507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119507#issuecomment-820081355
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How come the closure relies on systemd-minimal?

```
nix build github:nixos/nixpkgs/staging#netbsd.genassym
[1/21/28 built, 204 copied (833.3/834.1 MiB), 189.7 MiB DL] building systemd-minimal-247.6 (buildPhase): build flags: -j96 -l96
```

I'm also not sure how to perform a `why-depends` on `systemd-minimal`:

```
[matthew@swordfish:~]$ nix why-depends github:nixos/nixpkgs/staging#netbsd.genassym github:nixos/nixpkgs/staging#systemd-minimal
error: flake 'github:nixos/nixpkgs/staging' does not provide attribute 'packages.x86_64-linux.systemd-minimal', 'legacyPackages.x86_64-linux.systemd-minimal' or 'systemd-minimal'

[matthew@swordfish:~]$ nix why-depends github:nixos/nixpkgs/staging#netbsd.genassym github:nixos/nixpkgs/staging#systemd
'/nix/store/qs5fzq5giqcbkfil24zcsppvhgzhwfh7-genassym-netbsd-8.0' does not depend on '/nix/store/63kzhfms4a6z8glhvr70nzzj7hzpmng8-systemd-247.6'
```
