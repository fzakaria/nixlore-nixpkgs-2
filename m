From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.haskell-tools-nvim
Date: Sat, 03 Jun 2023 21:15:37 +0000
Message-ID: <235660.c1575198149@nixpkgs.nixlore.dev>
In-Reply-To: <235660@nixpkgs.nixlore.dev>
References: <235660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235660#issuecomment-1575198149
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking — I've figured out the issue; it's with my system, and knowing that you couldn't reproduce it pointed me at where to look.

I'm going to close this. I'd like to improve the documentation, but I don't know whether it would help other avoid this issue — perhaps there's a way to improve the error message, in this case? Please reopen if you think that would be worthwhile.

The successful build log
```console
structuredAttrs is enabled
Sourcing luarocks-move-data-hook.sh
Using luarocksMoveDataHook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing vim-gen-doc-hook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/12ik9jid7yprmw65gwsf41ap0g59k8w3-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
external_deps_dirs = {
  "/nix/store/shljxqzqgcigsl6x60wkhizh8dngpp84-wrap-lua-hook",
  "/nix/store/2wns4045gdcm3dfqifwmj4n3h0jppbkv-luarocks-3.9.1",
  "/nix/store/ww6iyx9jxrzfx8szihvbdp8dkyc5zax2-luarocks-move-rock",
  "/nix/store/yarfb5ycr0g5c9ipdxb3sr0hx5mw9ig3-vim-command-check-hook",
  "/nix/store/qv4s895rycc37i176fzanb7npxsj1889-vim-gen-doc-hook",
  "/nix/store/bv5acird31ybvcssr7xvaim7krc96y33-neovim-require-check-hook",
  "/nix/store/262bzzvs1dy7l45jv7xfxh6wlppdz85q-lua-5.1.5"
}
local_cache = ""
rocks_subdir = "haskell-tools.nvim-2023-05-29-rocks"
rocks_trees = {
  {
    ["name"] = "current",
    ["rocks_dir"] = "current",
    ["root"] = "/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29"
  },
  {
    ["name"] = "dep-0",
    ["rocks_dir"] = "/nix/store/ziny7q77n77g5nqxqby9pmnhxv6p2z9w-lua5.1-plenary.nvim-scm-1/plenary.nvim-scm-1-rocks",
    ["root"] = "/nix/store/ziny7q77n77g5nqxqby9pmnhxv6p2z9w-lua5.1-plenary.nvim-scm-1"
  },
  {
    ["name"] = "dep-1",
    ["rocks_dir"] = "/nix/store/g4yib91fhal6wkddiqyvnccirayq7k4k-lua5.1-luassert-1.9.0-1/luassert-1.9.0-1-rocks",
    ["root"] = "/nix/store/g4yib91fhal6wkddiqyvnccirayq7k4k-lua5.1-luassert-1.9.0-1"
  },
  {
    ["name"] = "dep-2",
    ["rocks_dir"] = "/nix/store/ag9hwj80kxy65s02rdzap2zald4xvijs-lua5.1-say-scm-1/say-scm-1-rocks",
    ["root"] = "/nix/store/ag9hwj80kxy65s02rdzap2zald4xvijs-lua5.1-say-scm-1"
  }
}
variables = {}

-- to create a flat hierarchy
lua_modules_path = "lua"


@nix { "action": "setPhase", "phase": "buildPhase" }
building
@nix { "action": "setPhase", "phase": "installPhase" }
installing

haskell-tools.nvim 1.9.1-1 depends on lua >= 5.1 (5.1-1 provided by VM)
haskell-tools.nvim 1.9.1-1 depends on plenary.nvim (scm-1 installed)
No existing manifest. Attempting to rebuild...
Couldn't load rockspec for plenary.nvim scm-1: Could not load rockspec file /nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/plenary.nvim/scm-1/plenary.nvim-scm-1.rockspec (/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/plenary.nvim/scm-1/plenary.nvim-scm-1.rockspec: No such file or directory)
haskell-tools.nvim 1.9.1-1 is now installed in /nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29 (license: GPL-2.0)

@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
Executing luarocksMoveDataHook
'/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/haskell-tools.nvim/1.9.1-1/./doc' -> '/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/./doc'
'/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/haskell-tools.nvim/1.9.1-1/./doc/CHANGELOG.md' -> '/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/./doc/CHANGELOG.md'
'/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/haskell-tools.nvim/1.9.1-1/./doc/CODE_OF_CONDUCT.md' -> '/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/./doc/CODE_OF_CONDUCT.md'
'/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/haskell-tools.nvim/1.9.1-1/./doc/CONTRIBUTING.md' -> '/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/./doc/CONTRIBUTING.md'
'/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/haskell-tools.nvim/1.9.1-1/./doc/LICENSE' -> '/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/./doc/LICENSE'
'/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/haskell-tools.nvim/1.9.1-1/./doc/README.md' -> '/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/./doc/README.md'
'/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/haskell-tools.nvim/1.9.1-1/./haskell-tools.nvim-1.9.1-1.rockspec' -> '/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/./haskell-tools.nvim-1.9.1-1.rockspec'
'/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/haskell-tools.nvim-2023-05-29-rocks/haskell-tools.nvim/1.9.1-1/./rock_manifest' -> '/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29/./rock_manifest'
Finished executing luarocksMoveDataHook
Executing vimPluginGenTags
Building help tags
Finished executing vimPluginInstallPhase
checking for references to /private/tmp/nix-build-lua5.1-haskell-tools.nvim-2023-05-29.drv-4/ in /nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29...
patching script interpreter paths in /nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29
@nix { "action": "setPhase", "phase": "vimCommandCheckHook" }
vimCommandCheckHook
Executing vimCommandCheckHook
@nix { "action": "setPhase", "phase": "neovimRequireCheckHook" }
neovimRequireCheckHook
Executing neovimRequireCheckHook

```
---

This was the output of `nix doctor`.
```console
> nix doctor
[FAIL] Multiple versions of nix found in PATH:
  /nix/store/gh9r42sf5nw51654pn1bs75nkqdcfg0z-nix-2.13.3/bin
  /nix/store/n33g0z76v6z45dyb7x1ahm6yiz607r8g-nix-2.3.16/bin

[PASS] All profiles are gcroots.
[FAIL] Warning: protocol version of this client does not match the store.
While this is not necessarily a problem it's recommended to keep the client in
sync with the daemon.

Client protocol: 1.34
Store protocol: 1.21

```
I had an old version of `nix` installed in my `default` profile. I think I'd pinned it when I converted to using flakes. As a result, `structuredAttrs` wasn't supported by the `nix-daemon`. I didn't even realize this was a thing that could happen? The fix was to upgrade the version of `nix` in my `default` profile, and then restart the nix daemon with the following.
```bash
sudo launchctl kickstart -k system/org.nixos.nix-daemon 
```
Now, `nix doctor` returns three `PASS`es.
```console
[PASS] PATH contains only one nix version.
[PASS] All profiles are gcroots.
[PASS] Client protocol matches store protocol.
```
