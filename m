From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 15 Jun 2023 04:55:57 +0000
Message-ID: <232576.c1592356726@nixpkgs.nixlore.dev>
In-Reply-To: <232576@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#issuecomment-1592356726
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs iirc `builtins.fetchGit` isn't available in restricted evaluation environments even with a hash declared.

Actually it *is* available!

It does check the git repo url against `allowed-uris`, so the Hydra administrators would need to add `https://github.com/oriansj/stage0-posix` to that list.  Or mirror it under `https://github.com/nixos/stage0-posix` and add that.

This works for me:
```
nix build -f '<nixpkgs>' minimal-bootstrap.stage0-posix.src \
  --system i686-linux \
  --option restrict-eval true \
  --option allowed-uris https://github.com/oriansj/stage0-posix
```
> the purpose of uploading this source tarball to tarballs.nixos.org is really just to establish the process in which others can update it with stage0-posix releases

Okay, but any process involving `tarballs.nixos.org` is super painful.  If this one git repo was the *only* thing you needed `tarballs.nixos.org` for, finding a way to avoid that would be a pretty big win.
