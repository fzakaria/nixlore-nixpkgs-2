From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Mon, 03 Jan 2022 22:02:30 +0000
Message-ID: <149812.c1004387735@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1004387735
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GTK file chooser requires a directory containing certain GSettings schemas (`${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}`) in `$XDG_DATA_DIRS` environment variable. Without it, the app will crash when file chooser is opened.
> 
> Every GTK app should have that set in a wrapper by `wrapGAppsHook`, which every GTK app should use but sometimes the maintainer does not add `wrapGAppsHook` to dependencies – perhaps the [docs](https://nixos.org/manual/nixpkgs/stable/#sec-language-gnome) are not clear enough?
> 
> Even if `wrapGAppsHook` is included, the setup hook might misbehave when the package has `strictDeps` enabled. Note that `strictDeps` are on by default for packages built with `buildPythonPackage` and `buildRustPackage`.
> 
> Finally, Qt uses GTK file chooser in some desktop environments, which basically requires all Qt apps to use `wrapGAppsHook` too to avoid crashing. The alternative would be [hardcoding](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gsettings-c) the schema path in GTK, which would prevent unwrapped apps from crashing but they might still be rendered improperly since the wrapper is also needed for rendering SVG icons by GTK.

@jtojnar In #153364 I am using the `wrapGAppsHook`, and it does not set `strictDeps`, however I still am having issues.

Adding `--prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}` to `gappsWrapperArgs` didn't work (it changes the error to `Settings schema 'org.gtk.Settings.FileChooser' is not installed` though), however adding `--prefix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}` did the trick. Setting both also fails with `Settings schema 'org.gtk.Settings.FileChooser' is not installed` error.

Maybe I understand it wrong, but it doesn't seem to be working as it should.
