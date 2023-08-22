From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nccl-2.16.5-1-cuda` build failure on x86_64-linux as of `a9b47d85`
Date: Tue, 22 Aug 2023 17:45:18 +0000
Message-ID: <245463.c1688645487@nixpkgs.nixlore.dev>
In-Reply-To: <245463@nixpkgs.nixlore.dev>
References: <245463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245463#issuecomment-1688645487
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce with

```bash
nix build --impure -L nixpkgs/a9b47d85#cudaPackages.nccl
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

https://gist.github.com/ConnorBaker/90a43c0d10f729b7decd80a0c4d155b7

If this is reproducible on your end, please re-open this!
