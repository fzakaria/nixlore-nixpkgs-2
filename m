From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.localSystem gccarch issue
Date: Sun, 24 Jan 2021 02:07:44 +0000
Message-ID: <110651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110651
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have been using 

```
  nixpkgs.localSystem = {
    gcc.arch = "znver2";
    gcc.tune = "znver2";
    system = "x86_64-linux";
  };
```

as part of my config for a while and recently (between yesterday and today) `nixos-rebuild` started complaining about not having that arch extension:

```
error: a 'x86_64-linux' with features {gccarch-znver2} is required to build '/nix/store/968sn36k96cy80gclrxg7df5zlac0fzv-bootstrap-stage0-glibc.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

**Additional context**
Will attempt to bisect the git history to check what changed but in case anyone is having issues will leave this documented.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.8.a-hardened, NixOS, 21.03.git.66744709d5d (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre264299.01291474ea9"`
 - channels(fabian): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110651
