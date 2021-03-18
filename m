From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: fix executable on Darwin
Date: Thu, 18 Mar 2021 09:39:03 +0000
Message-ID: <116338.c801775617@nixpkgs.nixlore.dev>
In-Reply-To: <116338@nixpkgs.nixlore.dev>
References: <116338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116338#issuecomment-801775617
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think sandboxing is even enabled on Darwin by default so this build failure isn't a blocker to me: https://github.com/NixOS/nix/pull/1821, https://github.com/NixOS/nixpkgs/issues/29087:

> - [ ] All Darwin Hydra builders have it enabled

```
bt1cn@pcclu01:~$ hydra-check --arch x86_64-darwin --channel master bambootracker
Build Status for bambootracker.x86_64-darwin on master
✔ bambootracker-0.4.6 from 2021-03-08 - https://hydra.nixos.org/build/138416305
```

The package compiled & runs just fine for me, with the default sandbox settings, when I freshly installed Nix on this macOS system and `nix-build` it from the branch. It sucks that sandboxing is disabled & qttools causes these problems in packages that depend on it but that's not for this PR to solve.
