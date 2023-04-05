From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.openmp: apply #197674 (fix cross compile)
Date: Wed, 05 Apr 2023 15:46:19 +0000
Message-ID: <222903.c1497712462@nixpkgs.nixlore.dev>
In-Reply-To: <222903@nixpkgs.nixlore.dev>
References: <222903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222903#issuecomment-1497712462
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm looks like the [FileCheck JSON error from #222220](https://github.com/NixOS/nixpkgs/pull/222220#issuecomment-1482656910) is [back](https://logs.nix.ci/?key=nixos/nixpkgs.222903&attempt_id=9132f550-7189-456e-94ee-b3253b7f371c) 🙁.

I'll see if I can reproduce locally.

---

I finally managed to reproduce this locally.

```bash
# using `cntr` and `breakpointHook` (set `postCheck` to `exit 4` or something)

cd build/llvm-src-unstable-2022-26-07/llvm/build

# Edit: /var/lib/cntr/build/llvm-src-unstable-2022-26-07/llvm/build/tools/polly/test/lit.site.cfg
# Edit: /var/lib/cntr/build/llvm-src-unstable-2022-26-07/llvm/build/tools/polly/test/Unit/lit.site.cfg
# Edit: /var/lib/cntr/build/llvm-src-unstable-2022-26-07/llvm/build/tools/polly/test/UnitIsl/lit.site.cfg
# Edit: /var/lib/cntr/build/llvm-src-unstable-2022-26-07/llvm/build/utils/lit/lit.site.cfg
# make paths point to `/var/lib/cntr/build`...

python3.10 ./bin/llvm-lit -svj88 --no-progress-bar \
    --param polly_site_config=tools/polly/test/lit.site.cfg \
    --param polly_unit_site_config=tools/polly/test/Unit/lit.site.cfg \
    --param polly_site_config=tools/polly/test/Unit/lit.site.cfg \
    --param polly_site_config=tools/polly/test/UnitIsl/lit.site.cfg \
    tools/polly/test \
    tools/polly/test/Unit \
    tools/polly/test/UnitIsl \
    utils/lit \
    test \
    --filter ScopPassManager

# Running ^ repeatedly is a fast way to reproduce
```

Sometimes there will be extra lines in gtest produced JSON files; for example, `build/tools/polly/unittests/ScopPassManager/ScopPassManagerTests-Polly-Unit-21548-1-3.json`:
```json
{
  "tests": 1,
  "failures": 0,
  "disabled": 0,
  "errors": 0,
  "timestamp": "2023-04-10T18:57:23Z",
  "time": "0s",
  "name": "AllTests",
  "testsuites": [
    {
      "name": "ScopPassRegistry",
      "tests": 1,
      "failures": 0,
      "disabled": 0,
      "errors": 0,
      "timestamp": "2023-04-10T18:57:23Z",
      "time": "0s",
      "testsuite": [
        {
          "name": "PrintScopInfo",
          "status": "RUN",
          "result": "COMPLETED",
          "timestamp": "2023-04-10T18:57:23Z",
          "time": "0s",
          "classname": "ScopPassRegistry"
        }
      ]
    }
  ]
}
]
}
```
(note the two extra lines)

the number of extra lines, contents, etc, are not consistent; sometimes I get:
```json
}
}
  ]
}
```
