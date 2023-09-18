From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Mon, 18 Sep 2023 13:30:19 +0000
Message-ID: <249259.c1723414464@nixpkgs.nixlore.dev>
In-Reply-To: <249259@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#issuecomment-1723414464
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing work, Connor!

> I'm not sure whether it's doing a deep comparison, but for me that's good enough for now.

It [does](https://github.com/NixOS/nix/blob/2a52ec4e928c254338a612a6b40355512298ef38/src/libexpr/eval.cc#L2443-L2462), but I suspect this is an internal detail, and I think it's fast for diverging sets and slow (linear in # attrs) for identical sets.

Regardless, I think that these ad hoc tests based on ad hoc passthru attributes aren't very useful, because they won't help noticing a potential new dependency propagating a diverging version of the toolkit. I think we want systematic tests that overlook the entire build environment/the whole closure, and one way to do this today is using setup hooks.

> `warnIf` in `broken`

Actually, your code does work, only the error message is a bit hard to notice (the very first line of the output):

```
trace: warning: Magma cudaPackages does not match cudaPackages
error:
       … while evaluating the attribute 'drvPath'
[...]
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘python3.10-torch-2.0.1’ in /home/ss/Sources/nixpkgs-connor-torch/pkgs/development/python-modules/torch/default.nix:503 is marked as broken, refusing to evaluate.
[...]
       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
