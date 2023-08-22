From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nccl-2.16.5-1-cuda` build failure on x86_64-linux as of `383e4b2b`
Date: Tue, 22 Aug 2023 17:47:48 +0000
Message-ID: <248242.c1688648480@nixpkgs.nixlore.dev>
In-Reply-To: <248242@nixpkgs.nixlore.dev>
References: <248242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248242#issuecomment-1688648480
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce with

```bash
nix build --impure -L nixpkgs/383e4b2b#cudaPackages.nccl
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

https://gist.github.com/ConnorBaker/c4491400dc7cb59bbde0d5090bfcb016

I did see `note: build failure may have been caused by lack of free disk space` in your log, for what it's worth.

If this is reproducible on your end, please re-open this!
