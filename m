From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AzureDataStudio Crashes when saving or opening files
Date: Mon, 14 Feb 2022 21:55:27 +0000
Message-ID: <159706.c1039607788@nixpkgs.nixlore.dev>
In-Reply-To: <159706@nixpkgs.nixlore.dev>
References: <159706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159706#issuecomment-1039607788
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could also reproduce the problem with azuredatastudio 1.33.0.

```console
$ nix-shell -p azuredatastudio
$ azuredatastudio --version
1.33.0
6783aa6967e8c6d086b6f04e5fbf527659981389
x64
$ azuredatastudio --verbose
...
(azuredatastudio:36225): GLib-GIO-ERROR **: 22:32:13.070: Settings schema 'org.gtk.Settings.FileChooser' does not contain a key named 'show-type-column'
```
The error message points to a mismatch between the currently active gsettings schema and the GTK+ version azuredatastudio uses.

The workaround reported [here](https://discourse.nixos.org/t/gtk-file-dialog-causes-segfaults-glib-gio-error-settings-schema-org-gtk-settings-filechooser-does-not-contain-a-key-named-show-type-column/6853/2) worked for me:
```console
$ mkdir -p ~/.local/share/glib-2.0/schemas
$ cp -pi  /nix/store/g2xxryy86xk29p8dgxggzz1q3qb1bhcm-gtk+3-3.24.30/share/gsettings-schemas/gtk+3-3.24.30/glib-2.0/schemas/gschemas.compiled ~/.local/share/glib-2.0/schema/
```
