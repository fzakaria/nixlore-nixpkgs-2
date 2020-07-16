From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix copy no-check-sigs flag is broken
Date: Thu, 16 Jul 2020 03:13:42 +0000
Message-ID: <93216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93216
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am going through the motions of setting up a binary cache on S3 using `nix copy`.

At first I did the following:
```bash
nix copy ---to s3://fmzakari-nixcache $(nix-build --no-out-link lolhello.nix)
```

This actually uploaded the NAR for glibc & lolhello (my custom derivation). 
I **have not** setup a signing key however and it did not emit any warning.

When trying to later _realise_ the derivation; it failed due to invalid signing key.

```bash
nix-store -r /nix/store/0y46qcgwmk8r0djq50qi57rbl6di6csk-lolhello --option substituters s3://fmzakari-nixcache
these paths will be fetched (0.03 MiB download, 0.18 MiB unpacked):
  /nix/store/0y46qcgwmk8r0djq50qi57rbl6di6csk-lolhello
warning: substituter 's3://fmzakari-nixcache' does not have a valid signature for path '/nix/store/0y46qcgwmk8r0djq50qi57rbl6di6csk-lolhello'
```

**Expected behavior**
`nix copy` should fail when `--no-check-sigs` is **not present** and no signing key is present

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.14-1rodete2-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(fmzakari): `"home-manager, nixpkgs-20.09pre234236.c87c474b17a"`
 - nixpkgs: `/home/fmzakari/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93216
