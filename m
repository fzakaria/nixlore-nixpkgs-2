From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 26 Dec 2022 22:14:44 +0000
Message-ID: <206951.c1365485664@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1365485664
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this locally:

```
$ nix show-derivation -f . darwin.builder --system aarch64-darwin > a
$ git commit --allow-empty -m test
$ nix show-derivation -f . darwin.builder --system aarch64-darwin > b
$ diff -u a b
--- a   2022-12-26 23:11:31.175857599 +0100
+++ b   2022-12-26 23:11:53.008634417 +0100
@@ -1,5 +1,5 @@
 {
-  "/nix/store/9fgpywcl1qgk5yrwwq9b829pncw4jrhi-create-builder.drv": {
+  "/nix/store/qj88p4c8b9nw8z6cg4cf425l5y4d1hah-create-builder.drv": {
     "args": [
       "-e",
       "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"
@@ -34,7 +34,7 @@
       "mesonFlags": "",
       "name": "create-builder",
       "nativeBuildInputs": "",
-      "out": "/nix/store/5ggib8k7z9k6ryzpnhijah8apsc071la-create-builder",
+      "out": "/nix/store/cxb5sjl4klf0l8b0r3qh5z4r1a9ldzqa-create-builder",
       "outputs": "out",
       "passAsFile": "buildCommand text",
       "patches": "",
@@ -44,13 +44,13 @@
       "stdenv": "/nix/store/s5rvpdf77v47cqy1n56wr5xlj3b7vzmm-stdenv-darwin",
       "strictDeps": "",
       "system": "aarch64-darwin",
-      "text": "#!/nix/store/x380x9d7gqh4ig9h50a7wx08p0s6622f-bash-5.1-p16/bin/bash\nKEYS=\"${KEYS:-./keys}\"\n/nix/store/npcq66nqv2wpzp3ma5s63vafnnivphxb-coreutils-9.1/bin/mkdir --parent \"${KEYS}\"\nPRIVATE_KEY=\"${KEYS}/builder_ed25519\"\nPUBLIC_KEY=\"${PRIVATE_KEY}.pub\"\nif [ ! -e \"${PRIVATE_KEY}\" ] || [ ! -e \"${PUBLIC_KEY}\" ]; then\n    /nix/store/npcq66nqv2wpzp3ma5s63vafnnivphxb-coreutils-9.1/bin/rm --force -- \"${PRIVATE_KEY}\" \"${PUBLIC_KEY}\"\n    /nix/store/kgp4br70j8w4k4lgsv8sk22hb51km36s-openssh-9.1p1/bin/ssh-keygen -q -f \"${PRIVATE_KEY}\" -t ed25519 -N \"\" -C 'builder@localhost'\nfi\nif ! /nix/store/2m2jha21jq3f51g0rd42y385v5vfkgih-diffutils-3.8/bin/cmp \"${PUBLIC_KEY}\" /etc/nix/builder_ed25519.pub; then\n  (set -x; sudo --reset-timestamp /nix/store/grd27v1gb7s0hqq7wrnqw88m60mlr8wk-install-credentials \"${KEYS}\")\nfi\nKEYS=\"$(nix-store --add \"$KEYS\")\" /nix/store/pd3vpvsg7sqri0pr9qpjr38g61wik1rz-nixos-vm/bin/run-nixos-vm\n\n"
+      "text": "#!/nix/store/x380x9d7gqh4ig9h50a7wx08p0s6622f-bash-5.1-p16/bin/bash\nKEYS=\"${KEYS:-./keys}\"\n/nix/store/npcq66nqv2wpzp3ma5s63vafnnivphxb-coreutils-9.1/bin/mkdir --parent \"${KEYS}\"\nPRIVATE_KEY=\"${KEYS}/builder_ed25519\"\nPUBLIC_KEY=\"${PRIVATE_KEY}.pub\"\nif [ ! -e \"${PRIVATE_KEY}\" ] || [ ! -e \"${PUBLIC_KEY}\" ]; then\n    /nix/store/npcq66nqv2wpzp3ma5s63vafnnivphxb-coreutils-9.1/bin/rm --force -- \"${PRIVATE_KEY}\" \"${PUBLIC_KEY}\"\n    /nix/store/kgp4br70j8w4k4lgsv8sk22hb51km36s-openssh-9.1p1/bin/ssh-keygen -q -f \"${PRIVATE_KEY}\" -t ed25519 -N \"\" -C 'builder@localhost'\nfi\nif ! /nix/store/2m2jha21jq3f51g0rd42y385v5vfkgih-diffutils-3.8/bin/cmp \"${PUBLIC_KEY}\" /etc/nix/builder_ed25519.pub; then\n  (set -x; sudo --reset-timestamp /nix/store/grd27v1gb7s0hqq7wrnqw88m60mlr8wk-install-credentials \"${KEYS}\")\nfi\nKEYS=\"$(nix-store --add \"$KEYS\")\" /nix/store/yphpd9i8w0vg0p3p70yck0vmmcdzq4fi-nixos-vm/bin/run-nixos-vm\n\n"
     },
     "inputDrvs": {
-      "/nix/store/7a0chkp8maxy1j20f3f937ikmxjkxisi-nixos-vm.drv": [
+      "/nix/store/c47v02plj8ziz3j0x13p7hdz8j0d7cxr-openssh-9.1p1.drv": [
         "out"
       ],
-      "/nix/store/c47v02plj8ziz3j0x13p7hdz8j0d7cxr-openssh-9.1p1.drv": [
+      "/nix/store/cn0bc111q4ha76ggmpfhywwpw411x3id-nixos-vm.drv": [
         "out"
       ],
       "/nix/store/g2npqs9fic2vvrxf117czf1j1936d63c-install-credentials.drv": [
@@ -74,7 +74,7 @@
     ],
     "outputs": {
       "out": {
-        "path": "/nix/store/5ggib8k7z9k6ryzpnhijah8apsc071la-create-builder"
+        "path": "/nix/store/cxb5sjl4klf0l8b0r3qh5z4r1a9ldzqa-create-builder"
       }
     },
     "system": "aarch64-darwin"
```

If it's git commits that's causing this, then I assume the darwin.builder needs to hard code a git revision, like in [release.nix](https://github.com/NixOS/nixpkgs/blob/70c476bbf7e1e33d771837bab6c50fca4d73c7f0/pkgs/top-level/release.nix#L11).
