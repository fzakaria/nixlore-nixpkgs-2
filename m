From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luarocks-package-updater improvements
Date: Mon, 27 Feb 2023 23:01:44 +0000
Message-ID: <218696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218696
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Thanks to @mrcjkb 's work https://github.com/nvim-neorocks/luarocks-tag-release , we should (I hope !) see more neovim plugins on luarocks.org .

I have some issues with the luarocks updater, mainly it's slow.
One way around I would be happy with is if I could update (unpin)/add only one target, similiar to what I mention in  https://github.com/NixOS/nixpkgs/issues/218584

- [x] one issue  is that if you run several luarocks process in parallel, they seem to overwrite their own manifest. Investigate/check htat's the case and see for a workaround (have each luarocks run with different  HOME or a proper upstream fix)
```
maintainers/scripts/update-luarocks-packages --github-token "$GITHUB_TOKEN" --proc 1
```
- [ ] the updater repeats this not nice warning:
```
Warning: Lua 5.1 interpreter not found at /nix/store/ffzdladqwg9xps985k7afy64w21skprr-lua-5.2.4

Modules may not install with the correct configurations. You may want to configure the path prefix to your build of Lua 5.1 using

   luarocks config --local lua_dir <your-lua-prefix>
```
- [ ] we should not create the derivation if it doesn't support that luaVersion (the disabled field); current implementation makes for confusing nixpkgs-review outputs:
```
7 packages marked as broken and skipped:
lua52Packages.telescope-manix lua52Packages.telescope-nvim lua53Packages.telescope-manix lua53Packages.telescope-nvim lua54Packages.haskell-tools-nvim lua54Packages.telescope-manix lua54Packages.telescope-nvim

8 packages built:
lua51Packages.haskell-tools-nvim lua51Packages.telescope-manix lua51Packages.telescope-nvim lua52Packages.haskell-tools-nvim lua53Packages.haskell-tools-nvim luajitPackages.haskell-tools-nvim luajitPackages.telescope-manix luajitPackages.telescope-nvim
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218696
