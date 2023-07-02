From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Sun, 02 Jul 2023 18:35:18 +0000
Message-ID: <240433.c1616767563@nixpkgs.nixlore.dev>
In-Reply-To: <240433@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#issuecomment-1616767563
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running `ofborg-eval` locally on my aarch64-darwin system:
```
nix-env --query --available --no-name --attr-path --out-path --option extra-experimental-features no-url-literals . -f .gc-of-borg-outpaths.nix --arg checkMeta true
```
where `.gc-of-borg-outpaths.nix` is copied from https://github.com/NixOS/ofborg/blob/released/ofborg/src/outpaths.nix.

I notice that it fails on this line:
```
raw_version = lib.pipe "${bootstrapTools}/lib/clang/" (with builtins; [ readDir attrNames ]);
```
when system is x86_64-darwin (I guess since I am on the other one). When it runs `readDir`, it realizes `bootstrapTools`, but for some reason an error occurs:
```
error: path '/nix/store/wn8fif83s2lwxl8n4s7916c3pj8lli6l-bootstrap-tools.drv' is not valid
```
