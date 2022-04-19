From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Apr 2022 15:34:03 +0000
Message-ID: <141883.c1102798015@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1102798015
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh .. stupid patchShebangs is confused by the `-S` option #77539 

https://github.com/NixOS/nixpkgs/blob/bf27ea9cdb0c7cdc1f7aee1a29914b83684dac03/pkgs/build-support/setup-hooks/patch-shebangs.sh#L64-L71

you could try

```nix
{
  postPatch = ''
    sed -i.bak 's|^#!/usr/bin/env -S deno|#! ${deno}/bin/deno|' ./third_party/webgpu-cts/src/tools/deno
    diff -u ./third_party/webgpu-cts/src/tools/deno{.bak,} || true; exit 1 # debug
  '';
```
