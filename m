From: "syncom" <syncom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Tue, 18 May 2021 23:26:32 +0000
Message-ID: <119657.c843632162@nixpkgs.nixlore.dev>
In-Reply-To: <119657@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#issuecomment-843632162
X-GitHub-Login: syncom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu I updated the PR description to point to the latest instructions for testing, as well as the `nix path-info -S` outputs.

I also tried it on a third machine (a Ubuntu VM), and got the same sha256sum value as provided in my last comment. Would you be able to cross check the result? The repro steps are as follows (I also did a `rm result; nix-collect-garbage` before)

```
git clone --depth 1 --branch syncom/deterministic-efiimg https://github.com/syncom/nixpkgs.git
pushd nixpkgs
git checkout e3cd6444584dc2d018a39ad7f94769caf043e621
popd
export NIX_PATH=nixpkgs=`pwd`/nixpkgs
git clone https://github.com/syncom/custom_nixos_iso.git
cd custom_nixos_iso/
git checkout b33fee2ae3eae23511692b6c031fab359ef0e773
nix-build iso.nix
```

Thanks again for your time and effort in helping with the verification.
