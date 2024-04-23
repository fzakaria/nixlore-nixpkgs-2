From: "allsey87" <allsey87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Tue, 23 Apr 2024 14:11:07 +0000
Message-ID: <217428.c2072422087@nixpkgs.nixlore.dev>
In-Reply-To: <217428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#issuecomment-2072422087
X-GitHub-Login: allsey87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was experimenting a bit with this PR and considering to revive it and noticed that the following works:
```
nix-build '<nixpkgs>' -I nixpkgs=https://github.com/AtnNn/nixpkgs/archive/emscripten.tar.gz \
  -A pkgsCross.emscripten.hello
```
However, this does not work:
```
nix-build '<nixpkgs>' -I nixpkgs=https://github.com/AtnNn/nixpkgs/archive/emscripten.tar.gz \
  --arg crossSystem '{ config = "wasm32-unknown-emscripten"; }' \
  -A hello
```
Instead it fails with the error, "Unknown libc emscripten".

Is this expected?
