From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CoqHammer integration with external ATPs broken
Date: Sat, 18 Jun 2022 07:03:26 +0000
Message-ID: <178109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178109
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

#173112 broke CoqHammer communication with external theorem provers, at least on `aarch64-darwin`. This is a mildly complicated issue to reproduce because of some intermittent but unrelated build failures, anyway,

### Steps To Reproduce
Save the following file as `coqhammer.v` in the root of nixpkgs
```coq
Require Import List.
From Hammer Require Import Hammer.
Import ListNotations.

Goal (forall A (l : list A), rev (rev l) = l).
  hammer.
Qed.
```
Run the following command:
```console
$ nix-shell --pure -E 'with import ./. {}; mkShell { buildInputs = [ coq_8_13 coqPackages_8_13.coqhammer cvc4 ]; }' --run "coqtop -l coqhammer.v"
```
On 5041c1bd4b505e6b55dd93e28afa2f2172eaa90c up to master it gives:
```console
$ nix-shell --pure -E 'with import ./. {}; mkShell { buildInputs = [ coq_8_13 coqPackages_8_13.coqhammer cvc4 ]; }' --run "coqtop -l coqhammer.v"
Welcome to Coq 8.13.2 (January 1980)
Detecting provers...
sh: eprover: command not found
Eprover not found
sh: vampire: command not found
Vampire not found
sh: z3_tptp: command not found
Z3 not found
CVC4 found
Extracting features...
Running provers (8 threads)...
Error: Hammer error: Dependency prediction failed.
Prediction command: predict /tmp/predict74bd43fea /tmp/predict74bd43dep /tmp/predict74bd43seq -n 64 -p knn 2>/dev/null < /tmp/predict74bd43conj > /tmp/coqhammer_outknn647679e3
Error: Hammer error: Dependency prediction failed.
Prediction command: predict /tmp/predict74bd43fea /tmp/predict74bd43dep /tmp/predict74bd43seq -n 256 -p knn 2>/dev/null < /tmp/predict74bd43conj > /tmp/coqhammer_outknn2567679e3
Error: Hammer error: Dependency prediction failed.
Prediction command: predict /tmp/predict74bd43fea /tmp/predict74bd43dep /tmp/predict74bd43seq -n 128 -p nbayes 2>/dev/null < /tmp/predict74bd43conj > /tmp/coqhammer_outnbayes1287679e3
Error: Hammer error: Dependency prediction failed.
Prediction command: predict /tmp/predict74bd43fea /tmp/predict74bd43dep /tmp/predict74bd43seq -n 32 -p nbayes 2>/dev/null < /tmp/predict74bd43conj > /tmp/coqhammer_outnbayes327679e3
Error: Hammer error: Dependency prediction failed.
Prediction command: predict /tmp/predict74bd43fea /tmp/predict74bd43dep /tmp/predict74bd43seq -n 256 -p nbayes 2>/dev/null < /tmp/predict74bd43conj > /tmp/coqhammer_outnbayes2567679e3
Error: Hammer error: Dependency prediction failed.
Prediction command: predict /tmp/predict74bd43fea /tmp/predict74bd43dep /tmp/predict74bd43seq -n 1024 -p nbayes 2>/dev/null < /tmp/predict74bd43conj > /tmp/coqhammer_outnbayes10247679e3
Error: Hammer error: Dependency prediction failed.
Prediction command: predict /tmp/predict74bd43fea /tmp/predict74bd43dep /tmp/predict74bd43seq -n 64 -p nbayes 2>/dev/null < /tmp/predict74bd43conj > /tmp/coqhammer_outnbayes647679e3
File "/Users/siraben/Git/forks/nixpkgs/coqhammer.v", line 6, characters 2-8:
Error:
Hammer failed: ATPs failed to find a proof.
You may try increasing the ATP time limit with 'Set Hammer ATPLimit N' (default: 20s).
```
### Expected behavior
The expected behavior is
```console
$ nix-shell --pure -E 'with import ./. {}; mkShell { buildInputs = [ coq_8_13 coqPackages_8_13.coqhammer cvc4 ]; }' --run "coqtop -l coqhammer.v"
Welcome to Coq 8.13.2 (January 1980)
Detecting provers...
sh: eprover: command not found
Eprover not found
sh: vampire: command not found
Vampire not found
sh: z3_tptp: command not found
Z3 not found
CVC4 found
Extracting features...
Running provers (8 threads)...
CVC4 (knn-64) succeeded
- dependencies: Lists.List.rev_involutive
Reconstructing the proof...
Tactic scongruence succeeded.
Replace the hammer tactic with:
        scongruence use: rev_involutive.
```
Bisection log:
```
# bad: [5041c1bd4b505e6b55dd93e28afa2f2172eaa90c] Merge pull request #178101 from Mic92/ruby-fixup
# good: [6766fb6503ae1ebebc2a9704c162b2aef351f921] Merge pull request #170688 from WolfangAukang/lifeograph-2.0.3
git bisect start '5041c1bd4b505e6b55dd93e28afa2f2172eaa90c' '6766fb6503ae1ebebc2a9704c162b2aef351f921'
# skip: [f0953c2c72d25dca8ce9ff2171d7e0444ba3e21a] Merge staging-next into staging
git bisect skip f0953c2c72d25dca8ce9ff2171d7e0444ba3e21a
# good: [bcbbbea82e5a0618f3a11126fea7210bb9af1031] ocamlPackages.cmdliner_1_0: Update license
git bisect good bcbbbea82e5a0618f3a11126fea7210bb9af1031
# bad: [6c4797f0120f5a0f824a105393446e46eaa7da6d] Merge pull request #147503 from OPNA2608/init/libvgm
git bisect bad 6c4797f0120f5a0f824a105393446e46eaa7da6d
# bad: [1461ead834295d5d49e0d29473ee8dfe8fbc29c9] wxcam: stdenv -> gcc10Stdenv
git bisect bad 1461ead834295d5d49e0d29473ee8dfe8fbc29c9
# bad: [1461ead834295d5d49e0d29473ee8dfe8fbc29c9] wxcam: stdenv -> gcc10Stdenv
git bisect bad 1461ead834295d5d49e0d29473ee8dfe8fbc29c9
# bad: [5ae3a14579efb2c68fc2ff42f90d4c34d06b38f8] Merge pull request #174512 from r-ryantm/auto-update/python3.10-ansible-compat
git bisect bad 5ae3a14579efb2c68fc2ff42f90d4c34d06b38f8
# good: [e021db39115439119aa4fcd6d14773171dda7b64] Merge pull request #174143 from fabaff/manticore-fix
git bisect good e021db39115439119aa4fcd6d14773171dda7b64
# good: [ffdc7226562eda2e058c8f7c969c7f8e59c69298] Merge pull request #171839 from mfeliu/fix/python3Packages.dash-update
git bisect good ffdc7226562eda2e058c8f7c969c7f8e59c69298
# good: [22aa8e5c7a19a9e74af9f223b0e033341629d92d] Merge pull request #174423 from fabaff/bump-angr
git bisect good 22aa8e5c7a19a9e74af9f223b0e033341629d92d
# bad: [27d54ad2e9c43f91c45ea543368a6a4e5af56ded] Merge pull request #174556 from prusnak/clboss
git bisect bad 27d54ad2e9c43f91c45ea543368a6a4e5af56ded
# good: [ea3f23b46756d6a157932f0dfa225fe4551a702e] Merge pull request #174416 from r-ryantm/auto-update/python3.10-mwoauth
git bisect good ea3f23b46756d6a157932f0dfa225fe4551a702e
# good: [d0f6b9d5966975de47510cbfa81e7e64bcaa9430] Merge pull request #174096 from GaetanLepage/pkg/mprocs
git bisect good d0f6b9d5966975de47510cbfa81e7e64bcaa9430
# good: [41a7a6caabeed1bfd596ac7accb88a7d4e1d189a] Merge pull request #174374 from lovesegfault/plex-update
git bisect good 41a7a6caabeed1bfd596ac7accb88a7d4e1d189a
# bad: [f905feccd0acc29ce0010d1f36c78abe0964bb2a] Merge pull request #174563 from SuperSandro2000/go-camo
git bisect bad f905feccd0acc29ce0010d1f36c78abe0964bb2a
# bad: [d113661156581c835df4fe5521ffc64128772f18] coqPackages: etc
git bisect bad d113661156581c835df4fe5521ffc64128772f18
# first bad commit: [d113661156581c835df4fe5521ffc64128772f18] coqPackages: etc
```
### Notify maintainers
@vbgl @CohenCyril @Zimmi48

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178109
