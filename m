From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire 0.3.77 (upstream) pavucontrol and plasma-pa device duplication
Date: Wed, 16 Aug 2023 08:16:03 +0000
Message-ID: <249179.c1680165659@nixpkgs.nixlore.dev>
In-Reply-To: <249179@nixpkgs.nixlore.dev>
References: <249179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249179#issuecomment-1680165659
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can do something like
> 
> ```nix
> services.pipewire.package = pkgs.pipewire.overrideAttrs(old: {
>     patches = old.patches ++ [ pkgs.fetchpatch({
>         url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/820ca90705ae78124958f1b96de3bdc7889c2d1e.diff";
>         hash = "";  # fill this in with the hash you get when it fails
>     }) ];
> });
> ```

Hash is `sha256-jpo6vw3/Ng7GrLAysHblXClc5LwavUtT73jLpUXMHbk=`, and the build fails:
```
[663/973] Compiling C object src/modules/libpipewire-module-protocol-pulse.so.p/module-protocol-pulse_manager.c.o
FAILED: src/modules/libpipewire-module-protocol-pulse.so.p/module-protocol-pulse_manager.c.o
gcc -Isrc/modules/libpipewire-module-protocol-pulse.so.p -Isrc/modules -I../src/modules -I. -I.. -Isrc -I../src -Ispa/include -I../spa/include -I/nix/store/jva3mqpnfhp4r9ah0hg22axddygs37x2-systemd-minimal-253.6-dev/include -I/nix/store/dlj6ph90bmlqi3wl9snw8jn9072hrhh7-dbus-1.14.8-de>
../src/modules/module-protocol-pulse/manager.c: In function 'registry_event_global_remove':
../src/modules/module-protocol-pulse/manager.c:644:24: error: 'struct pw_manager_object' has no member named 'change_mask'
  644 |                 o->this.change_mask = ~0;
      |                        ^
[664/973] Compiling C object src/modules/libpipewire-module-echo-cancel.so.p/module-echo-cancel.c.o
```

I'll just wait until the next point release, I cbf debugging this right now ^_^
