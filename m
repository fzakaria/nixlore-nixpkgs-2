From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang response files break ccache
Date: Sun, 20 Mar 2022 20:43:13 +0000
Message-ID: <119779.c1073344943@nixpkgs.nixlore.dev>
In-Reply-To: <119779@nixpkgs.nixlore.dev>
References: <119779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119779#issuecomment-1073344943
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this issue as well.

~~Can we perhaps add a [`export NIX_CC_USE_RESPONSE_FILE=0`](https://github.com/NixOS/nixpkgs/blob/166948d4794be5c56c6279bf580ac416b1bcf022/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L204) to the [`ccache-links` wrapper](https://github.com/NixOS/nixpkgs/blob/62b541455d2cef0f43defcf6ce8ce72561797be8/pkgs/development/tools/misc/ccache/default.nix#L89) (gated [on `isClang`](https://github.com/NixOS/nixpkgs/blob/62b541455d2cef0f43defcf6ce8ce72561797be8/pkgs/development/tools/misc/ccache/default.nix#L77), maybe)?~~
Edit: my bad, that doesn't work; we need the env var to be set before the outer layer of stdenv wrapper machinery runs. By the time we're in the ccache wrapper it's too late.

It's also not clear to me if this is a bug in `ccache` or intended behavior (I was not able to find an issue for it upstream) but it's definitely reproducible:
```bash
# Okay:
nix-shell -p stdenv --run 'bash -c "cc @<(echo --version)"'

# Not okay:
nix-shell -p ccache --run 'bash -c "ccache cc @<(echo --version)"'
```
