From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 09:38:55 +0000
Message-ID: <95226.c738680666@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738680666
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hello! That looks like an issue with `nixpkgs-mozilla`, which is what we use to pull in the Rust toolchain version we use (which is declared in the `rust-toolchain` file, in the root of the repo). I will try to reproduce that (i didn't try flakes much yet). For now you can try the `yusdacra/fix-nix-build-tag-bug` branch of the Veloren repository and see if it fixes it, or use `nix-env` to install it.
> > 
> > EDIT: The branch is merged into `master` now, so you can use `master` branch :)
> 
> It seems to have fixed the issue. I'm now getting a failure from `/nix/store/h42zql6d38gwglnb8q0dabsp3ypxkl5p-gitLfsCheck.drv`: [stderr](https://gist.github.com/lboklin/9deb52d755af38d388b243cfa9678d80).
> 
> Using same expression as before but with latest rev from master.

Yikes, that's my fault. It should've given you a message that says "git-lfs isn't setup, bla bla". `fetchgit` doesn't handle git-lfs so you'll need to setup git-lfs with the `postFetch` hook.
