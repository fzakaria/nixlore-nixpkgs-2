From: "MichaelPachec0" <MichaelPachec0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: Fix python script pathname error
Date: Fri, 30 Jun 2023 02:25:40 +0000
Message-ID: <240445.c1614026008@nixpkgs.nixlore.dev>
In-Reply-To: <240445@nixpkgs.nixlore.dev>
References: <240445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240445#issuecomment-1614026008
X-GitHub-Login: MichaelPachec0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds without errors except for a `Cannot find module 'json-pointer'`, which also happens during the build in current nixos-unstable and does not hinder the build as a whole, though it might be worth taking a look at that. 

Saw that too but I figured that would be out of scope for this patch; I might take a look into that later on. There is another possible bug in the package (lldb-argdumper is a bad symlink, or at least that how its reported by ls) that I also fixed locally (Albeit not in the way I would like, I was not able to fix the symlink so I made a copy of it instead and that worked). But that is also out of scope for this PR.

> Tested with VSCodium from nixos-unstable just now and the python interpreter works, debugging in general also works, and objects are once again being pretty-printed :D Thanks a lot for the PR

Thanks so much for making sure that the PR works on your setup as it does for me (been too lazy to properly setup vscode/vscodium here).
