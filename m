From: "tristanpemble" <tristanpemble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Tue, 31 May 2022 22:33:29 +0000
Message-ID: <173671.c1142700861@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#issuecomment-1142700861
X-GitHub-Login: tristanpemble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this PR prevents install of `awscli2` on `aarch64-darwin` (and I assume `x86_64-darwin`):

```
error: Package ‘python3.9-awscrt-0.13.5’ in /nix/store/rlvr437ayvsz96c391zc7zxlzdknhwq3-nixpkgs-src/pkgs/development/python-modules/awscrt/default.nix:57 is marked as broken, refusing to evaluate.
```

`awscli2` installed and ran fine on 21.11, and continues to if I force install with `NIXPKGS_ALLOW_BROKEN=1`. I don't know if that's enough to conclude that the awscrt package is incorrectly marked broken, but it seems that way
