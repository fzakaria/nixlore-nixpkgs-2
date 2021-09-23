From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Thu, 23 Sep 2021 21:57:34 +0000
Message-ID: <139213.c926191742@nixpkgs.nixlore.dev>
In-Reply-To: <139213@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213#issuecomment-926191742
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2 cents: It seems the fix has 2 requirements which kind of conflict with each other with current `makeWrapper` approach:
- the wrapped binary ideally would keep its original name, and probably stay in its original folder relative to its assets and other binaries (in case it tries to do nasty things like `path.join(dirname($0), '/sibling_bin')`
- the wrapper script probably should be accessible from `package/bin/orig_bin_name`, in order to remain compatible with nix code that expect the binary to be in that path

A possible generic solution I can see would be the original package and its unwrapped binaries be put in a separate derivation, in this case, an internal `plasma-workspace-unwrapped` package, and `plasma-workspace/bin/plasmashell` would then wrap/exec `xxxx-plasma-workspace-unwrapped/bin/plasmashell`.

This would then possibly add the problem where other packages that expect other files (other binaries, share, lib, etc) to be present in `plasma-workspace`, but maybe symbolic links to the unwrapped packages could ensure compatibility. This way, both wrapped and unwrapped executables would keep the original name (fixing said issue), assets would be accessible from both pkgs paths and relative paths would keep working.
Could something like that work?
