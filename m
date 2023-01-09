From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Mon, 09 Jan 2023 14:33:46 +0000
Message-ID: <208103.c1375713860@nixpkgs.nixlore.dev>
In-Reply-To: <208103@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#issuecomment-1375713860
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for commenting on an already merged PR, but I'm simply not sure of this should be addressed in nixpkgs or in neovim.

This PR included patches that can't be applied to the current neovim master branch:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/hpzbz67g0skd2yr9vnxyln8h7nsdnbfq-djgr0qhqyz2q5axc1vh8snhxwv743xql-source
source root is djgr0qhqyz2q5axc1vh8snhxwv743xql-source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/jnp9n2x9cdvl47da3656illrd3p2qvb5-system_rplugin_manifest.patch
patching file runtime/autoload/remote/host.vim
patching file runtime/plugin/rplugin.vim
applying patch /nix/store/k7nfml473rvcs6sm5ir3yl9c9yc9sf4d-neovim-build-make-generated-source-files-reproducible.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 594 (offset 19 lines).
patching file runtime/lua/vim/shared.lua
Hunk #1 succeeded at 457 (offset 10 lines).
patching file scripts/genvimvim.lua
patching file src/nvim/CMakeLists.txt
Hunk #1 succeeded at 264 (offset -5 lines).
Hunk #2 FAILED at 320.
1 out of 2 hunks FAILED -- saving rejects to file src/nvim/CMakeLists.txt.rej
patching file src/nvim/api/keysets.lua
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file src/nvim/api/keysets.lua.rej
patching file src/nvim/auevents.lua
Hunk #1 succeeded at 127 with fuzz 1 (offset 2 lines).
patching file src/nvim/generators/gen_api_dispatch.lua
Hunk #1 succeeded at 426 (offset 65 lines).
patching file src/nvim/generators/gen_eval.lua
Hunk #1 succeeded at 73 (offset 27 lines).
patching file src/nvim/generators/gen_events.lua
patching file src/nvim/generators/gen_keysets.lua
patching file src/nvim/generators/gen_options.lua
Hunk #1 succeeded at 159 (offset 1 line).
Hunk #2 succeeded at 192 (offset 1 line).
```

This isn't an issue with the neovim version in nixpkgs.

It only manifests itself if you try to use the flake that is part of the neovim repository, which is used to build nightly versions: https://github.com/neovim/neovim/blob/9cd7edc6ad884f59b0be9dda3523ff88f4dca705/contrib/flake.nix#L13
They override attributes of the nixpkgs version, which pulls in the patches in this PR.

Commenting on here first, because there is an upstream PR that would make the patches obsolete (I think): https://github.com/neovim/neovim/pull/21586
