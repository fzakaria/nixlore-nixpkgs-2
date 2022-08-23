From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 5.2.0 -> 5.3.0
Date: Tue, 23 Aug 2022 12:03:47 +0000
Message-ID: <187943.c1223972418@nixpkgs.nixlore.dev>
In-Reply-To: <187943@nixpkgs.nixlore.dev>
References: <187943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187943#issuecomment-1223972418
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some issue on darwin, I reproed the error, it gets truncated in the ofborg logs:

```
ERROR: /private/var/tmp/_bazel__nixbld4/9c9b94825125c5babe7db21f87ec0e2a/external/local_config_cc/BUILD:74:20: in cc_toolchain_config rule @local_config_cc//:local:
Traceback (most recent call last):
        File "/private/var/tmp/_bazel__nixbld4/9c9b94825125c5babe7db21f87ec0e2a/external/local_config_cc/cc_toolchain_config.bzl", line 156, column 43, in _impl
                path = ctx.attr.tool_paths["llvm-cov"],
Error: key "llvm-cov" not found in dictionary
```

I see there's been a lot of changes to code coverage support between `5.2.0` and `5.3.0`, so it's likely one of them caused this, and it needs `llvm-cov` now.
