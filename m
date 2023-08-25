From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phog: init at 0.1.3
Date: Fri, 25 Aug 2023 13:42:17 +0000
Message-ID: <251249.c1693382151@nixpkgs.nixlore.dev>
In-Reply-To: <251249@nixpkgs.nixlore.dev>
References: <251249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251249#issuecomment-1693382151
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, got this working by adding `wrapGAppsHook` to `nativeBuildInputs` and then adding this:
```nix
postPatch = ''
  sed -i /phog_plugins_dir/d build-aux/post_install.py  #< instead of setting DESTDIR = ""
  substituteInPlace src/greetd.c \
    --replace '/usr/share/wayland-sessions' '/run/current-system/sw/share/wayland-sessions/' \
    --replace '/usr/share/xsessions' '/run/current-system/sw/share/xsessions'
'';
preFixup = ''
  gappsWrapperArgs+=(
    --prefix PATH : ${lib.makeBinPath [ bash squeekboard ]}
    --prefix XDG_DATA_DIRS : "${gnome.gnome-shell}/share/gsettings-schemas/${gnome.gnome-shell.name}"
  )
'';
```
then because that patch changes phog to look for sessions in `/run/current-system/sw/share/wayland-sessions/`, to deploy this you want the `services.greetd` config from above plus this:
```nix
environment.pathsToLink = [
  "/share/wayland-sessions"
  "/share/xsessions"
];
environment.systemPackages = [
  # whichever DE you want to launch, e.g. `phosh`, `sxmo-utils`, etc.
];
```
those hardcoded `/usr/share/*sessions` paths are [here](https://gitlab.com/mobian1/phog/-/blob/main/src/greetd.c?ref_type=heads#L29). longer term fix may be to ask upstream to read sessions from the `XDG_DATA_DIRS` environment variable.
