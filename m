From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Wed, 26 May 2021 23:10:23 +0000
Message-ID: <123972.c849178641@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-849178641
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer https://github.com/DieracDelta/flakes/blob/flakes/flake.nix with `nix build .#nixosConfigurations.desktop.config.system.build.toplevel -L`. I apologize since my config files are pretty messy. The TLDR is that I am setting an overlay with the master's version of nixpkgs that generates a `latest_kernel` package here: https://github.com/DieracDelta/flakes/blob/flakes/flake.nix#L194. Then I am importing https://github.com/DieracDelta/flakes/blob/flakes/hosts/hw/desktop.nix into my desktop configuration. This imports https://github.com/DieracDelta/flakes/blob/flakes/hosts/hw/shared.nix. None of these files seem particularly suspicious, and this was working on an earlier commit (before the ATI fix was pushed). I am not sure why it's failing. I'm also "pretty sure" that I'm not setting things twice. Perhaps I'm forcing a throw to be evaluated by setting something twice somewhere else. It is not `boot.kernelPackages`, though as far as I can tell.

It's worth mentioning that you should be able to reproduce this without actually building anything by cloning the repo and running the build command. The ATI error happens immediately.
