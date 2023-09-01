From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Fri, 01 Sep 2023 16:14:34 +0000
Message-ID: <249165.c1702997209@nixpkgs.nixlore.dev>
In-Reply-To: <249165@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#issuecomment-1702997209
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can just remove the . for now, it was never necessary in the first place I'm pretty sure.

That seems like a reasonable partial mitigation for now... Though I think we should prefer using `lib.filesystem.pathType path` anyway and only fall back to using the hack when it `== "symlink"`.

Then I'd argue that we should remove most of the checking here. Given that the check is an unreliable hack, there's no real benefit of displaying a message like

> error: ~/.config/nixpkgs/overlays.nix should be a file

vs

> error: opening directory '~/.config/nixpkgs/overlays.nix': Not a directory

(we may still need a form of `isDir` to handle `<nixpkgs-overlays>` properly but if we can avoid using it for `homeOverlaysFile` and `homeOverlaysDir` then that eliminates most of our problems)
