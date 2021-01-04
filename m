From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/7]_kakounePlugins:_use_vim=E2=80=99s_update.py_script_?= =?utf-8?q?to_generate_plugins?=
Date: Mon, 04 Jan 2021 01:07:24 +0000
Message-ID: <108363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108363
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Similar to vim plugins, kakoune plugins are simple Git(Hub) repos that are easy to package. While this is tedious to do by hand, the update.py script makes it as convenient as 1. adding single line for the repo and 2. running a script and it even scales to half a thousand plugins (wohoo!).

#### General changes

To avoid duplicating the script, the kakoune update script imports vim’s script and only changes a few configuration variables and the output function. That needs a few updates in the vim script to make it generic over the editor, but it was already pretty generic in the first place.
The interesting commits in this regard is
0911a9e vimPlugins: make update.py generic over editor.

#### Kakoune specific changes

As it is simple with the script, I added a few kakoune plugins:
- alexherbo2/replace-mode.kak
- alexherbo2/sleuth.kak
- danr/kakoune-easymotion
- Delapouite/kakoune-registers
- enricozb/tabs.kak
- greenfork/active-window.kak
- JJK96/kakoune-rainbow
- kakoune-editor/kakoune-extra-filetypes
- occivink/kakoune-buffer-switcher

The plugins that were there previously are still available under the same name as before (aliased if the previous name did not match the git repository name) and seem to be still working (I didn’t try all of them but the generated code looks fine).

**Edit:** Some plugins are updated by this pr and I think their usage changed a bit. I have the following in my `kakrc` for powerline:
```js
hook global KakBegin .* %{
	powerline-start
	require-module powerline
	set global powerline_format 'bufname line_column position filetype mode_info'
	set global powerline_shorten_bufname short
	powerline-theme-tomorrow-night
}
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc kakoune plugin maintainers: @eraserhd, @nrdxp, @buffet
cc vim plugin maintainers: @jonringer, @softinio

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108363
base-commit: 9e0a3e5a645eca0fa383f5577ef12fbfa985a92d
