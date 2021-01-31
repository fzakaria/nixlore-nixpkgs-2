From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installer.luksroot test failing on master (sometimes)
Date: Sun, 31 Jan 2021 17:11:02 +0000
Message-ID: <111223.c770415102@nixpkgs.nixlore.dev>
In-Reply-To: <111223@nixpkgs.nixlore.dev>
References: <111223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111223#issuecomment-770415102
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the latest Hydra build [succeeded](https://hydra.nixos.org/build/136069924), a local build on the same commit (5ff6700bb824a6d824fa021550a5596f6c3f64e7) still fails. This provides further evidence for the race condition theory, and that we haven’t seen the last of this bug.

I’m on a Ryzen 7 1800X (8 cores/16 threads). To test the number-of-cores theory, I tried this patch, and it succeeded:

```diff
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -286,7 +286,7 @@ let
 
           # builds stuff in the VM, needs more juice
           virtualisation.diskSize = 8 * 1024;
-          virtualisation.cores = 8;
+          virtualisation.cores = 1;
           virtualisation.memorySize = 1536;
 
           # Use a small /dev/vdb as the root disk for the
```
