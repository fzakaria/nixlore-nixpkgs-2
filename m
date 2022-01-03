From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Mon, 03 Jan 2022 21:51:58 +0000
Message-ID: <149812.c1004383128@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1004383128
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK file chooser requires a directory containing certain GSettings schemas (`${gtk3}/share/gsettings-schemas/${gtk3.name}`) in `$XDG_DATA_DIRS` environment variable. Without it, the app will crash when file chooser is opened.

Every GTK app should have that set in a wrapper by `wrapGAppsHook`, which every GTK app should use but sometimes the maintainer does not add `wrapGAppsHook` to dependencies – perhaps the [docs](https://nixos.org/manual/nixpkgs/stable/#sec-language-gnome) are not clear enough?

Even if `wrapGAppsHook` is included, the setup hook might misbehave when the package has `strictDeps` enabled. Note that `strictDeps` are on by default for packages built with `buildPythonPackage` and `buildRustPackage`.

Finally, Qt uses GTK file chooser in some desktop environments, which basically requires all Qt apps to use `wrapGAppsHook` too to avoid crashing. The alternative would be [hardcoding](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gsettings-c) the schema path in GTK, which would prevent unwrapped apps from crashing but they might still be rendered improperly since the wrapper is also needed for rendering SVG icons by GTK.

**Edit:** Sometimes `wrapGAppsHook` functionality is also broken by the maintainer or the underlying infrastructure they use as was the case with `buildDotnetModule` here. Usually it involves either [overriding `fixupPhase`](https://github.com/jtojnar/nixpkgs-hammering/blob/a24b5537fab53dec6dc638576bff19606ad4a33b/explanations/fixup-phase.md) or trying to replace `wrapGAppsHook` without understanding all its intricacies.
