From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper mktemp invokation incompatible with MacOS
Date: Mon, 02 Oct 2023 16:32:36 +0000
Message-ID: <258607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258607
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [`cc-wrapper` invokes `mktemp` with the `--tmpdir` flag](https://github.com/NixOS/nixpkgs/blob/f5892ddac112a1e9b3612c39af1b72987ee5783a/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L249), which [is not supported on MacOS](https://www.unix.com/man-page/osx/1/mktemp/).

### Steps To Reproduce
I do not have a short reproducer. However, the issue was observed on [this GitHub actions CI run](https://github.com/tweag/rules_nixpkgs/actions/runs/6351506068/job/17252837990?pr=423#step:6:1221) in a cgo context.
```
  # runtime/cgo
  mktemp: illegal option -- -
  usage: mktemp [-d] [-q] [-t prefix] [-u] template ...
         mktemp [-d] [-q] [-u] -t prefix 
```
The issue can be resolved by applying the following change to `cc-wrapper.sh`:
```diff
@@ -246,7 +246,7 @@ if [[ -e @out@/nix-support/cc-wrapper-hook ]]; then
 fi

 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
-    responseFile=$(mktemp --tmpdir cc-params.XXXXXX)
+    responseFile=$(mktemp "${TMPDIR:-/tmp}/cc-params.XXXXXX")
     trap 'rm -f -- "$responseFile"' EXIT
     printf "%q\n" \
        ${extraBefore+"${extraBefore[@]}"} \
```
### Expected behavior
The `mktemp` error should not have occurred. The code under test used to work, and failed after an update of the nixpkgs revision in use from ea4c80b39be4c09702b0cb3b42eab59e2 to 6500b4580c2a1f3d0f980d32d285739d8e156d92.

### Screenshots
n/a

### Additional context
The commit range includes the following two commits that touch on `mktemp`:
- 520a544ee5f90541b8a457b12d3d17f74f80d515 adds `mktemp --tmpdir` to the strip setup-hook
- 6f2b3ba027f0d74614ba1b21f15ea45b0beb0385 adds `mktemp --tmpdir` to the cc-wrapper for response file handling
The latter one seems to be the cause of the issue.

Similar issues were described in https://github.com/NixOS/nixpkgs/issues/254104#issuecomment-1718173892 and https://github.com/numtide/devshell/issues/10#issuecomment-1516612414.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258607
