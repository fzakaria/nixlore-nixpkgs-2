From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 16:13:46 +0000
Message-ID: <216246.c1462341222@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462341222
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think when updating `node-packages.nix`, `node2nix` uses the contents of `pkgs/applications/editors/vscode/extensions/rust-analyzer/build-deps/package.json` (among other files). This means that I can't update `node-packages.nix` _before_ I update the `rust-analyzer` extension because its package.json won't include the `anser` dependency yet, so it won't be included in `node-packages.nix`.
> 
> I also can't update it _after_ I update the extension because then the extension won't build until `node-packages.nix` is updated again.
> 
> This means that it has to be updated in the same PR as the extension because the extension dependencies changed (unless I'm missing something obvious).

Right. It is local lock to this extension then? I was thinking it was a general bump of JS packages (global). (I'm still trying to check this here.)
