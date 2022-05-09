From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkmm3: 3.24.5 -> 3.24.6
Date: Mon, 09 May 2022 14:13:35 +0000
Message-ID: <171385.c1121157997@nixpkgs.nixlore.dev>
In-Reply-To: <171385@nixpkgs.nixlore.dev>
References: <171385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171385#issuecomment-1121157997
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks okay: https://gitlab.gnome.org/GNOME/gtkmm/-/compare/3.24.5...3.24.6

Gtk:
* TreeValueProxy: Declare copy constructor =default, avoiding warnings from the clang++ compiler
* Object::_release_c_instance(): Unref orphan managed widgets

Demos:
* SizeGroup demo: Set active items in the combo boxes, so something is shown

Build with Meson:
* MSVC build: Support Visual Studio 2022
* Specify 'check' option in run_command()
* Check if Perl is required for building documentation
* Don't use deprecated python3.path() and execute(..., gui_app: ...)

---

All four build failures are already failing on master.

Result of `nixpkgs-review pr 171385` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome.gnome-documents
- jucipp
- synfigstudio

  4 packages failed to build:

- spring
- springLobby
- subtitleeditor
- workrave

  76 packages built:

- adapta-gtk-theme
- adriconf
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ayu-theme-gtk
- blueberry
- capitaine-cursors
- cherrytree
- cinnamon.cinnamon-screensaver
- cinnamon.iso-flags-png-320x420
- cinnamon.iso-flags-svg
- clevis
- dablin
- dblatexFull
- disorderfs
- eiciel
- emojione
- fim
- gImageReader
- glom
- gnome.gnome-system-monitor
- gobby
- goocanvasmm2
- gparted
- gsmartcontrol
- gtkmm3
- gtksourceviewmm
- gtksourceviewmm4
- gtkspellmm
- guitarix
- horizon-eda
- inkscape
- inkscape-extensions.applytransforms
- inkscape-with-extensions
- iso-flags
- jstest-gtk
- k40-whisperer
- kabeljau
- rep (kakounePlugins.rep)
- lifeograph
- luksmeta
- mate.mate-system-monitor
- mate.mate-utils
- mojave-gtk-theme
- nemiver
- nextcloud-client
- numix-cursor-theme
- numix-solarized-gtk-theme
- nwg-launchers
- open-vm-tools
- paprefs
- pavucontrol
- pdfchain
- pdfslicer
- plata-theme
- pop-gtk-theme
- pulseeffects-legacy
- python310Packages.diagrams
- python310Packages.inkex
- python39Packages.diagrams
- python39Packages.inkex
- rawtherapee
- snes9x-gtk
- solvespace
- tang
- udiskie
- waybar
- wayfire
- wayfirePlugins.wf-shell (wayfireApplications-unwrapped.wayfirePlugins.wf-shell)
- wayfireApplications-unwrapped.wcm
- wcm
- whatsapp-for-linux
- wpa_supplicant_gui
