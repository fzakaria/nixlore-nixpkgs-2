From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra jobs should more predictably import nixpkgs so that cache hits collide with flake imports
Date: Tue, 21 Dec 2021 10:40:34 +0000
Message-ID: <151534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151534
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'd like to mirror the hydra netboot builds that are pushed to the public nixos cache by referencing their derivation, but it's proving to be hard.

When I look at hydra's reproduce script, it's... calling `nix-build` with a bunch of args including a meticulous nixpkgs that I'm not even sure I can reproduce properly in pure eval mode.

ex:

```

if ! [ -d "$inputDir" ]; then
    info "fetching Git input ‘nixpkgs’ from ‘https://github.com/NixOS/nixpkgs.git’ (commit d87b72206aadebe6722944f541f55d33fd7046fb)..."
    requireCommand git
    inputDirTmp="$inputDir.tmp"
    rm -rf "$inputDirTmp"
    mkdir -p "$inputDirTmp"
    git clone 'https://github.com/NixOS/nixpkgs.git' "$inputDirTmp"
    (cd "$inputDirTmp" && git checkout 'd87b72206aadebe6722944f541f55d33fd7046fb')
    revCount="$(cd "$inputDirTmp" && (git rev-list 'd87b72206aadebe6722944f541f55d33fd7046fb' | wc -l))"
    rm -rf "$inputDirTmp/.git"
    mv "$inputDirTmp" "$inputDir"
    echo -n $revCount > "$tmpDir/nixpkgs/rev-count"
else
    revCount="$(cat "$tmpDir/nixpkgs/rev-count")"
fi

args+=(--arg 'nixpkgs' "{ outPath = $inputDir; rev = \"d87b72206aadebe6722944f541f55d33fd7046fb\"; shortRev = \"d87b722\"; revCount = $revCount; }")
```

Can we simplify / unify this somehow so that this is less of an issue. Alternatively maybe someone has the right syntax to get the same exact derivation to build from pure eval Nix? I guess I could emulate that exact set of steps in shell, but... 👀 flakes...

Or maybe just have another set of derivations that use flake compat to ensure we're just building the way flakes users would build for maximum hits?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151534
