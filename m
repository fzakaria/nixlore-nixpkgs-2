From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Tue, 25 May 2021 14:44:56 +0000
Message-ID: <124215.c847930953@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-847930953
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It didn't work for me [in devos](https://github.com/divnix/devos/issues/296#issuecomment-847013609), but I think that's an issue with my lack of knowledge

so first go ahead and update the nixos input @codygman, but since this issue is messing up your existing nix.conf, you'll also need to call `nixos-rebuild` with an extra option: `--option extra-sandbox-paths "/bin/sh=/nix/store/<bash-derivation>/bin/sh"`, this should update your system to a revision that includes the fix
