From: "avinashkanaujiya" <avinashkanaujiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_No_such_schema_=E2=80=9Corg.gnome.mutter=E2=80=9D?=
Date: Sat, 25 Nov 2023 12:25:04 +0000
Message-ID: <114514.c1826296361@nixpkgs.nixlore.dev>
In-Reply-To: <114514@nixpkgs.nixlore.dev>
References: <114514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114514#issuecomment-1826296361
X-GitHub-Login: avinashkanaujiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this to my config.
```
services.xserver.desktopManager.gnome = {
    # enable = true;
    extraGSettingsOverridePackages = [ pkgs.gnome.mutter ];
    extraGSettingsOverrides = ''
      [org.gnome.mutter]
      experimental-features=['scale-monitor-framebuffer', ]
    '';
  };
```

But I am getting below error, what should I do?
```
stderr: building Nix...

stderr: building the system configuration...

stderr: these 6 derivations will be built:

stderr:   /nix/store/s9nl9y7zsshdyjqqad680d408xh3g2pz-gnome-gsettings-overrides.drv
  /nix/store/v3j0jjllixmjjdypv2yviw7wrkf9w8mm-set-environment.drv
  /nix/store/h5k91z90a8y4109r8jciwyqsxnsrvizl-etc-profile.drv
  /nix/store/r0a5i2dwkn1lvsvmbls0x3rwf7ww96xj-etc-pam-environment.drv
  /nix/store/37xzbzgh6mskn61dal9w161vlih20n1z-etc.drv
  /nix/store/sp9rb8pjvy2dgr3g53dz2y6k5ca5l2k8-nixos-system-nixos-24.05beta357.19cbff58383a.drv

stderr: building '/nix/store/s9nl9y7zsshdyjqqad680d408xh3g2pz-gnome-gsettings-overrides.drv'...

stderr: Warning: Schema ?org.gnome.system.locale? has path ?/system/locale/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy? has path ?/system/proxy/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.http? has path ?/system/proxy/http/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.https? has path ?/system/proxy/https/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.ftp? has path ?/system/proxy/ftp/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Warning: Schema ?org.gnome.system.proxy.socks? has path ?/system/proxy/socks/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
Override for key “experimental-features” in schema “org.gnome.mutter” in override file “/nix/store/4ryx9gljzzj0ms6rxc4ybsfq4rhxzh7d-gnome-gsettings-overrides/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas/zz-nixos-defaults.gschema.override” is not in the list of valid choices and --strict was specified; exiting.

stderr: error: builder for '/nix/store/s9nl9y7zsshdyjqqad680d408xh3g2pz-gnome-gsettings-overrides.drv' failed with exit code 1

stderr: error: 1 dependencies of derivation '/nix/store/r0a5i2dwkn1lvsvmbls0x3rwf7ww96xj-etc-pam-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v3j0jjllixmjjdypv2yviw7wrkf9w8mm-set-environment.drv' failed to build

stderr: error: 1 dependencies of derivation '/nix/store/37xzbzgh6mskn61dal9w161vlih20n1z-etc.drv' failed to build

stderr: error: 1 dependencies of derivation '/nix/store/sp9rb8pjvy2dgr3g53dz2y6k5ca5l2k8-nixos-system-nixos-24.05beta357.19cbff58383a.drv' failed to build

child process exited with code 100

```

UPDATE
I removed `'x11-randr-fractional-scaling'`, so now it worked, but no independent scaling available.
