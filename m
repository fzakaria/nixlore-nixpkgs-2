From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Fri, 27 Oct 2023 03:08:12 +0000
Message-ID: <256324.c1782217339@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1782217339
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like something broke over the last week:

The current base is <https://github.com/nixos/nixpkgs/commit/280e17b0d73f65a9dc280d1c4c7c872d756ead70>

The base from last week was <https://github.com/nixos/nixpkgs/commit/028029876bfa413723e05630cce969ad6312b3d0>

After running
```console
git rebase --onto 028029876bfa413723e05630cce969ad6312b3d0 280e17b0d73f65a9dc280d1c4c7c872d756ead70
```
I was able to build `magma` successfully with
```nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = ["8.7"];
}
```
I'll force-push the rebase shortly so the branch is in a *more* working state.

Looks like I'll have some bisecting to do this weekend 😢
