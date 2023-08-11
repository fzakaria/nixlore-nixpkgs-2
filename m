From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv{3,4}: move cudatoolkit to propagatedBuildInputs
Date: Fri, 11 Aug 2023 05:53:57 +0000
Message-ID: <144157.c1674243287@nixpkgs.nixlore.dev>
In-Reply-To: <144157@nixpkgs.nixlore.dev>
References: <144157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144157#issuecomment-1674243287
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hacker1024 I tried to reproduce the failure the original issue had but was unable to with

```bash
$ cat ~/.config/nixpkgs/config.nix 
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
  cudaForwardCompat = false;
}
$ nix build --impure -L github:nixos/nixpkgs/7fd504ce341d59b0ae2e8dc4469cc3ce3891eeb8#qimgv
```

(the commit 7fd504ce341d59b0ae2e8dc4469cc3ce3891eeb8 is from earlier today).

We had some changes in how CMake-based projects handle/use CUDA redistributables which could be preventing this issue from occurring again: https://github.com/NixOS/nixpkgs/pull/233581.

Do you have a reproducer for the failure?
