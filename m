From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx-engines.table-other does not work
Date: Wed, 10 Dec 2025 02:52:23 +0000
Message-ID: <126748.c3635135653@nixpkgs.nixlore.dev>
In-Reply-To: <126748@nixpkgs.nixlore.dev>
References: <126748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126748#issuecomment-3635135653
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmickelin 

>  A new option i18n.inputMethod.fcitx5.disabledAddons could simplify this a lot.

I oppose this, because `i18n.inputMethod.fcitx5.settings` can do this already. A convention option isn't necessary. But we can add a documentation about it.

> Actually, looking at the Debian package linked above, they seem to have done exactly what I'm suggesting.

I oppose this because it break original packages into smaller ones which isn't provided by upstream. IMO, packages should keep upstream codebase and functionalities in the same unit. Upstream packs them togather, and they should be in one package as well in nixpkgs without seperating them by `module-*`, `pinyin` and etc.

> Restructure the fcitx5-chinese-addons, to make the optional dependencies optional and disabled by default.

New options to control these features sounds great. But they should be open by default because these cmake flags are open by default and avoid breaking existing users. PR is welcome.

> Add dependencies to fcitx5-table-* as mentioned.

The upstream build doesn't mention chinese-addon. You should report implicit dependencies to the upstream instead of here. 
Furthermore,  the implicit dependencies is for runtime, not build time, and addons are worked with wrapper in nixpkgs. If dependencies are added in each addon, the wrapper may complain conflictions when symlink.
It is a better method to document implicit dependencies in nixpkgs for users so as to know what they should do instead of implicit handling. 
~~Or add a check in fcitx5-with-addons to inject missing runtime automatically.~~

> Move the fcitx5-table-* packages to the same scope as fcitx5-chinese-addons (or whatever becomes of it), since having them at the top level while their dependency is buried in the QT scope makes little sense.

Dependencies are divided into two parts: buildtime and runtime. There is no buildtime deps for `fcitx5-table-*` in qt, so they are put out of qt.

Runtime deps are loaded by fcitx5 not each addon itself. 
A discussible solution is to add some flags, for instance, named `runtime_deps_addons`, in each fcitx5 addons's passthru, and inject them into wrapper automatically.
