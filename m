From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME gtd app
Date: Tue, 04 Aug 2020 12:33:03 +0000
Message-ID: <93370.c668567816@nixpkgs.nixlore.dev>
In-Reply-To: <93370@nixpkgs.nixlore.dev>
References: <93370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93370#issuecomment-668567816
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was playing around with liblarch.
With `nix-env -f . -iA python38Packages.liblarch --show-trace` the tests of liblarch runs fine but i get a Segmentation fault:
```bash
test_refresh_every_time_with_parameters (tests.test_filteredtree.TestFilteredTree) ... ok
test_refresh_only_with_new_filter (tests.test_filteredtree.TestFilteredTree) ... ok
test_add_children_first (tests.test_liblarch.TestLibLarch)
Set children of a task first and only then add it tree. ...
(nix_run_setup:94): Gtk-CRITICAL **:  _gtk_style_provider_private_get_settings: assertion 'GTK_IS_STYLE_PROVIDER_PRIVATE (provider)' failed
/nix/store/masjzvyyqdlfywk5wgsblpjnbkviafd4-setuptools-check-hook/nix-support/setup-hook: line 4:    94 Segmentation fault      (core dumped) /nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/bin/python3.8 nix_run_setup test
builder for '/nix/store/qgk7y7pk8p28ir0qk3zdwgfpi1g5wfb9-python3.8-liblarch-3.0.1.drv' failed with exit code 139
error: build of '/nix/store/qgk7y7pk8p28ir0qk3zdwgfpi1g5wfb9-python3.8-liblarch-3.0.1.drv' failed

```

pkgs/development/python-modules/liblarch/default.nix
```nix
{ stdenv, fetchFromGitHub, python3, buildPythonPackage, gobject-introspection, wrapGAppsHook, pango, gdk-pixbuf, atk }:

buildPythonPackage rec {
  version = "3.0.1";
  pname = "liblarch";

  src = fetchFromGitHub {
    owner = "getting-things-gnome";
    repo  = "liblarch";
    rev = "v${version}";
    sha256 = "0xv2mfvyzipbny3iz8vll77wsqxfwh28xj6bj1ff0l452waph45m";
  };

  nativeBuildInputs = [
    gobject-introspection
    wrapGAppsHook
    pango
    gdk-pixbuf
    atk
  ];

  propagatedBuildInputs = with python3.pkgs; [
    pygobject3
    gst-python
  ];


  meta = with stdenv.lib; {
    description = "A python library built to easily handle data structure such are lists, trees and acyclic graphs";
    homepage = "https://github.com/getting-things-gnome/liblarch";
    downloadPage = "https://github.com/getting-things-gnome/liblarch/releases";
    license = licenses.lgpl3Only;
    maintainers = [ maintainers.dasj19 ];
    platforms = platforms.linux;
  };
}
```
pkgs/top-level/python-packages.nix
```
  liblarch = callPackage ../development/python-modules/liblarch { };
```
