From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Mon, 04 Jul 2022 17:23:10 +0000
Message-ID: <160978.c1174021034@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#issuecomment-1174021034
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this. I just took a quick look at your pr, and it seems that the overrides in `overrides.nix` should mainly add dependencies and set the `postInstall` phase instead of redefining the whole extension. That would make manual version bumps in `overrides.nix` superfluous. [Vim plugins](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vim/plugins) might serve as an inspiration.

By the way, the versions in `generated.nix` and `overrides.nix` already diverged. For example `zxh404.vscode-proto3`:
- at 0.5.5 as automatically generated in `generated.nix`
- at 0.5.4 as manually overridden in `override.nix`
