From: "jduan" <jduan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install shellcheck on mac (apple silicon)
Date: Thu, 09 Sep 2021 05:05:50 +0000
Message-ID: <137159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137159
X-GitHub-Login: jduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't install shellcheck on my mac laptop which has apple silicon (m1). The error message looks like this:
```
Failures:

  test/UnliftIO/IO/FileSpec.hs:165:5:
  1) UnliftIO.IO.File.writeBinaryFileDurable write
       uncaught exception: IOException of type PermissionDenied
       /private/tmp/nix-build-unliftio-0.2.19.drv-0/rio12038/writeBinaryFileDurable-write: openBinaryFile: permission denied (Permission denied)

  To rerun use: --match "/UnliftIO.IO.File/writeBinaryFileDurable/write/"

  test/UnliftIO/IO/FileSpec.hs:176:9:
  2) UnliftIO.IO.File.writeBinaryFileDurable default-permissions
       expected: Permissions {readable = True, writable = True, executable = False, searchable = False}
        but got: Permissions {readable = True, writable = False, executable = False, searchable = False}

  To rerun use: --match "/UnliftIO.IO.File/writeBinaryFileDurable/default-permissions/"

  test/UnliftIO/IOSpec.hs:14:7:
  3) UnliftIO.IO.getMonotonicTime increases
       predicate failed on: 0.0

  To rerun use: --match "/UnliftIO.IO/getMonotonicTime/increases/"

Randomized with seed 819012350

Finished in 4.9021 seconds
118 examples, 3 failures
Test suite unliftio-spec: FAIL
Test suite logged to: dist/test/unliftio-0.2.19-unliftio-spec.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/i03azw7z8hds87svpplw0w2nnlnksb7k-unliftio-0.2.19.drv' failed with exit code 1
cannot build derivation '/nix/store/4l2zcfjkvj3917vc43fj91w3x13ykbpd-conduit-1.3.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jhcqzg8v5x6nvs46n0izk64c179fb85s-xml-conduit-1.9.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/405hnkfxfcm4x5axqmv9ixmmxf1ilims-pandoc-2.14.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xlpi4s2gm5vjwawh8cmp7mfyy259fa1l-shellcheck-0.7.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xlpi4s2gm5vjwawh8cmp7mfyy259fa1l-shellcheck-0.7.2.drv' failed
```
I'm actually not sure if apple silicon matters or not.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.shellcheck

### Expected behavior
Expect to be able to install shellcheck.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.5.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(jduan): `"home-manager, nixpkgs-21.11pre312620.6cc260cfd60"`
 - nixpkgs: `/Users/jduan/.nix-defexpr/channels/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137159
