From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-engines.table-other does not work
Date: Tue, 09 Dec 2025 14:05:19 +0000
Message-ID: <126748.c3632440461@nixpkgs.nixlore.dev>
In-Reply-To: <126748@nixpkgs.nixlore.dev>
References: <126748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126748#issuecomment-3632440461
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To expand on this: Yes, there are implicit dependencies between `fcitx5-table-*` and `fcitx5-chinese-addons` that need to be made explicit, because right now the packages are just broken.

However, the connection is counter-intuitive and would come as a surprise to users like me or the creator of this bug report, who just want to have an input method for phonetic script or Latex (in my case). So say we add the dependencies, and people start installing it without much thought. They are unlikely to even notice the dependency, and that in turn pulls in all these extra optional addons silently. This just doesn't feel right to me. Especially not if one component contains a network-connected addon, which gets enabled by default and connects to GoogleCN.

The documentation on how CloudPinyin performs lookups isn't great, so it's hard to assess the security impact: https://fcitx-im.org/wiki/Cloudpinyin. The wiki says it triggers automatically when you type any text of a certain length, but the addon itself has a configured keybinding. It sounds like it's only actually active in the Pinyin input modes, but regardless, I'm not at all comfortable with any network connected components near my keyboard input. Likewise, OpenCC has no English-language documentation, so I can't even figure out if it has any network connectivity, or if it runs locally.

So in my opinion, there are a few things that should be done to fix this:
- Add dependencies to `fcitx5-table-*` as mentioned.
- Restructure the `fcitx5-chinese-addons`, to make the optional dependencies optional and disabled by default. They could either be reenabled by adding `override`-able flags to the Nix package (see above for the CMake flags), or by moving them to separate packages and using the `fcitx5-chinese-addons-with-features (pkgs: [ pkgs.fcitx5-addon-cloudpinyin pkgs.fcitx5-addon-opencc ])` pattern to install them.
- Make the Table addon from `fcitx5-chinese-addons` completely orthogonal to the Pinyin addon, as far as possible. According to the dependencies listed in their respective `.conf` files, they really don't depend on each other in any way, and could be made into separate packages (`fcitx5-addon-table` and `fcitx5-addon-pinyin`, say). The Table addon _does_ depend on `pinyinhelper`. Still counter-intuitive, but it's not Nix's responsibility to try to decouple these. At least it doesn't seem to be a security concern.
- Move the `fcitx5-table-*` packages to the same scope as `fcitx5-chinese-addons` (or whatever becomes of it), since having them at the top level while their dependency is buried in the QT scope makes little sense.
- If the package _can't_ be broken up for some reason, the NixOS module system should at the very least make it so that the addons are disabled by default, e.g. setting 
  ```nix
  i18n.inputMethod.fcitx5.settings.globalOptions = { 
    "Behavior/DisabledAddons" = { 
      "0" = "chttrans";
      "1" = "cloudpinyin"; 
    };
  }
  ```
  A new option `i18n.inputMethod.fcitx5.disabledAddons` could simplify this a lot.

----

**EDIT:** Actually, looking at the Debian package linked above, they seem to have done exactly what I'm suggesting. There are separate and optional packages called `fcitx5-table` and `fcitx5-pinyin`, and packages for each module, e.g. `fcitx5-module-cloudpinyin`. The `table` package does pull in the `pinyin` one transitively. But importantly, most of the `module-*` packages are marked as "recommended" and are entirely optional. We should copy what they are doing. Here is their build configuration, listing which build artifacts to include in each package: https://salsa.debian.org/input-method-team/fcitx5-chinese-addons/-/tree/master/debian?ref_type=heads
