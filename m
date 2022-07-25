From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jameica: crash with No GSettings schemas are installed
Date: Mon, 25 Jul 2022 20:38:19 +0000
Message-ID: <182863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182863
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When a user starts [jameica](https://search.nixos.org/packages?channel=22.05&show=jameica&from=0&size=50&sort=relevance&type=packages&query=jameica) and opens a file dialog the application crashes with `(Jameica 2.10.2:1041067): GLib-GIO-ERROR **: 22:23:21.974: No GSettings schemas are installed on the system
`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open jameica
2. create a "workspace"
3. file -> manage backups -> restore different backup

### Expected behavior
Opens a gtk file dialog

### Additional context
jameica crashes on every file dialog for me. the backup path is just the easiest accessible and something a user may come along quickly.
```
(Jameica 2.10.2:1055961): Gtk-CRITICAL **: 22:32:14.066: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkScrollbar
[Mon Jul 25 22:32:13 CEST 2022][INFO][main][de.willuhn.jameica.hbci.synchronize.SynchronizeEngine.getBackends] loading synchronize backends
[Mon Jul 25 22:32:14 CEST 2022][INFO][main][de.willuhn.jameica.hbci.synchronize.AbstractSynchronizeBackend.getJobProviders] loading synchronize providers for backend FinTS/HBCI
[Mon Jul 25 22:32:14 CEST 2022][INFO][main][de.willuhn.jameica.hbci.synchronize.AbstractSynchronizeBackend.getJobProviders]   found 6 provider(s)
[Mon Jul 25 22:32:14 CEST 2022][INFO][main][de.willuhn.jameica.hbci.synchronize.AbstractSynchronizeBackend.getJobProviders] loading synchronize providers for backend Scripting
[Mon Jul 25 22:32:14 CEST 2022][INFO][main][de.willuhn.jameica.hbci.synchronize.AbstractSynchronizeBackend.getJobProviders]   found 1 provider(s)
[Mon Jul 25 22:32:14 CEST 2022][INFO][main][de.willuhn.jameica.hbci.synchronize.AbstractSynchronizeBackend.getJobProviders] loading synchronize providers for backend non-HBCI (Hibiscus Mashup)
[Mon Jul 25 22:32:14 CEST 2022][INFO][main][de.willuhn.jameica.hbci.synchronize.AbstractSynchronizeBackend.getJobProviders]   found 2 provider(s)

(Jameica 2.10.2:1055961): Gtk-CRITICAL **: 22:32:17.057: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkScrollbar

(Jameica 2.10.2:1055961): GLib-GIO-ERROR **: 22:32:17.965: No GSettings schemas are installed on the system
[1]    1055961 trace trap (core dumped)  jameica

```
i was already playing around a bit with the wrapGAppsHook, but i just dont get it running atm.
so maybe someone else want to take a look on that.

i am running a kde session on wayland, but i doubt that it make any difference on gnome or other DE.

### Notify maintainers

@flokli @r3dl3g

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
shawn•~» nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.11-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220723.42ca9be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(shawn): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/v30d42gs5j2x46486d3jrx23hr9qhdvh-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182863
