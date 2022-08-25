From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Luarocks package versions override Vim Plugin versions
Date: Thu, 25 Aug 2022 16:55:24 +0000
Message-ID: <188302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188302
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not sure if this is intended behavior or not, but while trying to track down a bug in gitsigns-nvim plugin, I realized that the version of the plugin I had installed in neovim was not actually the version specified in the the vim plugins generated file.

A recent neovim change started producing an error when using the gitsigns plugin.  The author recently put in a fix, and the version specified in the vim plugin file includes the fix for this error: https://github.com/NixOS/nixpkgs/blob/963d27a0767422be9b8686a8493dcade6acee992/pkgs/applications/editors/vim/plugins/generated.nix#L3163

However, I was still running into the error and had reported it to the plugin author.  After some back and forth, and a bunch of digging, I realized that the version that was actually installed in my neovim was a much earlier version, and thats when I discovered that this plugin (and presumably Plenary as well), gets overridden with the version in Luarocks here: https://github.com/NixOS/nixpkgs/blob/03428dbaaa23d6bf458770907b0927b377c873a8/pkgs/development/lua-modules/generated-packages.nix#L515

Is this intended behavior?  If so, is there a way to make it more obvious to end users that these plugins in the vim generated plugins file is effectively ignored?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup neovim in nix with the gitsigns-nvim plugin
2. Observe that the installed gitsigns plugin uses the luarocks version

### Expected behavior
I possibly expect it to use the gitsigns version specified in the vim plugin generated file.

### Notify maintainers
@Scoder12 @teto 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(fmoda3): `""`
 - channels(root): `"nixpkgs-21.11pre329302.d14ae62671f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188302
