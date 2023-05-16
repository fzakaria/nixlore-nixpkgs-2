From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Tue, 16 May 2023 15:59:18 +0000
Message-ID: <158968.c1549949109@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1549949109
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this breaks [msteen's nix-prefetch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/nix-prefetch/default.nix).
```
nix-prefetch fetchFromGitHub --owner hrsh7th --repo nvim-cmp --rev 768548bf4980fd6d635193a9320545bb46fcb6d8
error: anonymous function at /nix/store/pzhdk2xd7k1j1sd2c8fqxgi35w5i9zrl-source/pkgs/build-support/fetchgithub/default.nix:4:1 called without required argument 'repo'
```
(I've seen equivalent issues with fetchgit instead of fetchFromGitHub)

Pinning nixpkgs in NIX_PATH to 60d3ce948ee94d2066547226fbb07e6898b7b84c (this commit's parent) resolve the issue:
```sh
export NIX_PATH='nixpkgs=/nix/store/ggpfzfa3v97fnxi734c2160qignm361m-source'
```
Because https://github.com/berberman/nvfetcher uses this nix-prefetch, it is currently broken (see https://github.com/berberman/nvfetcher/issues/96)

(Edit: parent commit hash)
