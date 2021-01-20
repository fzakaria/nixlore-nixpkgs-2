From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?makeself_failing_to_build_on_Hydra:_=E2=80=9CNot_enough_space_l?= =?utf-8?q?eft_in_/build_(2546273408_KB)_to_decompress_./makeself-test.run?= =?utf-8?q?_(1_KB)=E2=80=9D?=
Date: Wed, 20 Jan 2021 12:20:46 +0000
Message-ID: <110149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110149
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the nixos-unstable channel is blocked because [nixos.ova](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.ova.x86_64-linux) is failing due to its dependency [nixpkgs.makeself](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.makeself.x86_64-linux):

```
Not enough space left in /build (2845170688 KB) to decompress ./makeself-test.run (1 KB)
Use --nodiskspace option to skip this check and proceed anyway
Consider setting TMPDIR to a directory with more free space.
testQuiet:20:Failed
…
Done. 2 passed. 1 failed. 0 skipped.

*** ERROR: Test 'extracttest' failed!

make: *** [Makefile:20: test] Error 1
builder for '/nix/store/h6kp4lp90gqwwxnjy7bp528haid0rbk9-makeself-2.4.2.drv' failed with exit code 2
```

I haven’t been able to reproduce this locally. The error doesn’t make sense. It seems to come from [here](https://github.com/megastep/makeself/blob/release-2.4.2/makeself-header.sh#L597):

```sh
    leftspace=\`MS_diskspace "\$tmpdir"\`
    if test -n "\$leftspace"; then
        if test "\$leftspace" -lt $USIZE; then
            echo
            echo "Not enough space left in "\`dirname \$tmpdir\`" (\$leftspace KB) to decompress \$0 ($USIZE KB)" >&2
            echo "Use --nodiskspace option to skip this check and proceed anyway" >&2
            if test x"\$keep" = xn; then
                echo "Consider setting TMPDIR to a directory with more free space."
            fi
            eval \$finish; exit 1
        fi
    fi
```

But plainly 2845170688 is not less than 1, unless there’s a signed 32-bit overflow bug in `/bin/sh`, which I don’t think there is? Is `/bin/sh` something wacky on Hydra?

**Notify maintainers**
@wmertens

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [makeself]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110149
