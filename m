From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nccl-2.16.5-1-cuda` build failure on x86_64-linux as of `9daeb4c4`
Date: Tue, 22 Aug 2023 17:50:30 +0000
Message-ID: <250439.c1688651921@nixpkgs.nixlore.dev>
In-Reply-To: <250439@nixpkgs.nixlore.dev>
References: <250439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250439#issuecomment-1688651921
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce with

```bash
nix build --impure -L nixpkgs/9daeb4c4#cudaPackages.nccl
```

Contents of `~/.config/nixpkgs/config.nix`:

```nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.0" ];
}
```

Build log:

https://gist.github.com/ConnorBaker/132914d72392fd639693a96a033e6a2e

If this is reproducible on your end, please re-open this!
