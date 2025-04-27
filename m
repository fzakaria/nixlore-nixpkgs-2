From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Sun, 27 Apr 2025 13:24:54 +0000
Message-ID: <119244.c2833458804@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-2833458804
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After four years using and contributing to NixOS, I changed my mind.

Now I think we should configure kernel parameters with `boot.kernel.sysctl` instead of inventing a NixOS option for each of them. This also aligns to the spirit of NixOS/rfcs#42.

The following configuration achieves the same functionality as the configuration inside the PR description without rebuilding the kernel:

```nix
{
  boot.kernel.sysctl."zswap.enable" = true;
  boot.kernel.sysctl."zswap.compressor" = "lz4";
  boot.kernel.sysctl."zswap.zpool" = "z3fold";
}
```
