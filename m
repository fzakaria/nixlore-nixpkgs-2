From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: 0.13.1 -> 0.14.0
Date: Wed, 02 Dec 2020 19:44:38 +0000
Message-ID: <105669.c737454090@nixpkgs.nixlore.dev>
In-Reply-To: <105669@nixpkgs.nixlore.dev>
References: <105669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105669#issuecomment-737454090
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably just mark it broken on darwin.

Yes, seems like all the bazel packages are broken on darwin for quite some time already. bazel-watcher's last successful build was on 2020-07-02... :open_mouth: according to https://hydra.nixos.org/build/131796200 (from 2020-11-30 19:44:26)-- it constantly fails with:
```
[22 / 430] checking cached actions
In file included from external/com_google_protobuf/src/google/protobuf/compiler/main.cc:33:
external/com_google_protobuf/src/google/protobuf/compiler/cpp/cpp_generator.h:40:10: fatal error: 'string' file not found
#include <string>
         ^~~~~~~~
1 error generated.
```
(https://nix-cache.s3.amazonaws.com/log/2hacd90axczfv73119l8mardnwqbgw30-bazel-watcher-0.13.1.drv)
