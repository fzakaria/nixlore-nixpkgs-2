From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: topgrade 6.8.0 fails to build on MacOs (darwin)
Date: Sun, 02 May 2021 21:05:12 +0000
Message-ID: <119866.c830871795@nixpkgs.nixlore.dev>
In-Reply-To: <119866@nixpkgs.nixlore.dev>
References: <119866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119866#issuecomment-830871795
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that 54c7a0f42287f63c2db8086a8ad46ac981364378 is the culprit which broke `topgrade`.

Spent a week bisecting nixpkgs. TL;DR here's the summary:

```
git checkout 4eb136c0468ec68778447407a4f7e722fccde3d2 # Known good commit
nix-build --attr topgrade # success
git cherry-pick 54c7a0f42287f63c2db8086a8ad46ac981364378 # Suspect bad commit
nix-build --attr topgrade # fails with the same error as above (go take a break, it will probably build overnight)
```
