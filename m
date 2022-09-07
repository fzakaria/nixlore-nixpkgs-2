From: "ul" <ul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install packages in user environment anymore on NixOS (22.05) `error: this derivation has bad 'meta.outputsToInstall' `
Date: Wed, 07 Sep 2022 22:08:48 +0000
Message-ID: <189555.c1239955673@nixpkgs.nixlore.dev>
In-Reply-To: <189555@nixpkgs.nixlore.dev>
References: <189555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189555#issuecomment-1239955673
X-GitHub-Login: ul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem with `python3` (EDIT: not only python, actually any package I'm trying to install or remove directly with `nix-env`) package on macOS:

```
❯ nix-env -uA nixpkgs.python3
error: this derivation has bad 'meta.outputsToInstall'
❯ nix-env -e python3
uninstalling 'python3-3.10.6'
error: this derivation has bad 'meta.outputsToInstall'
```

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(ul): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Updating channels doesn't help, the problem persists for a while already, and I cannot roll back because of bad timing for garbage collection when I didn't realise yet that there is a problem with upgrades.
