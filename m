From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildBazelPackage: provide a way to run the tests, maybe have a `bazelTestTarget` ?
Date: Wed, 07 Sep 2022 03:53:36 +0000
Message-ID: <190095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190095
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good to be able to run bazel tests in the `checkPhase`.

Due to the magic that the `buildBazelPackage` does in the background (fetching/accessing the fixed output derivation, setting various flags...), it is not  as easy as simply running `bazel test //...`

## Wish
Similar to the `bazelTarget`, I'd like to be able to set `bazelTestTarget` that then executes `${bazel with all the magic} test ${bazelTestTarget}` if `doCheck = true`.

I suspect it might be easily derived from the regular build rule, however I am not as versed yet in nix to be able to contribute that.

(context: I am maintaining [verible](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/verible/default.nix) and would like to run the tests as part of the build checks).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190095
