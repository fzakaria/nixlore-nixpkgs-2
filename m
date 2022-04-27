From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 02:14:17 +0000
Message-ID: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using prisma v3.12.0 sourced from nixpkgs/master, the @prisma/client library errors out with:
```
throw new PrismaClientInitializationError(`Unable to load Node-API Library from ${import_chalk4.default.dim(this.libQueryEnginePath)}, Library may be corrupt`, this.config.clientVersion);

PrismaClientInitializationError: Unable to load Node-API Library from /nix/store/gvv3vbqx7sxb3va391bh8ps2p20axkc6-prisma-engines-3.12.0/lib/libquery_engine.node, Library may be corrupt
```
Using an earlier version that packages 3.11.0 works fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a node project with this configuration https://gist.github.com/DAlperin/d57f9412f98a1ae965fce9443b81b2cd
2. Run `prisma generate` from inside the devshell
3. Attempt to use the generated @prisma/client

### Expected behavior
@prisma/client should initialize and function correctly

### Notify maintainers

@pamplemousse @pimeys @superherointj

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170550
