From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magma
Date: Thu, 09 Mar 2023 17:27:51 +0000
Message-ID: <220357.c1462465787@nixpkgs.nixlore.dev>
In-Reply-To: <220357@nixpkgs.nixlore.dev>
References: <220357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220357#issuecomment-1462465787
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin can you tell me more about what hardware you're using, and what your `config.nix` looks like?

For reference, `nix build --impure -L nixpkgs/master#magma` runs without issue for me with

```nix
# ~/.config/nixpkgs/config.nix 
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.6" ];
  cudaForwardCompat = false;
}
```

using a 4090 and an i9 13900k:

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.14-200.fc37.x86_64, Fedora Linux, 37 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.14.0pre20230208_ec78896`
 - channels(connorbaker): `"nixpkgs"`
 - nixpkgs: `/home/connorbaker/.nix-defexpr/channels/nixpkgs`
```

EDIT:

Would you also try building with https://github.com/NixOS/nixpkgs/pull/220366? I made some changes there that moved the CUDA runtime stub and NVCC into `nativeBuildInputs`. I'm curious if that helps at all.
