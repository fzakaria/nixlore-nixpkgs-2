From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EasyEffects and Nemo: GSettings Schema folders not added to XDG_DATA_DIRS
Date: Thu, 22 Sep 2022 15:02:27 +0000
Message-ID: <192434.c1255157211@nixpkgs.nixlore.dev>
In-Reply-To: <192434@nixpkgs.nixlore.dev>
References: <192434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192434#issuecomment-1255157211
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `wrapGAppsHook` is intended to add the settings schemas to `XDG_DATA_DIRS` for the programs themselves, not for the system. We consider schemas internal to the programs and libraries and do not expose them globally since you can have multiple programs depending on incompatible versions of libraries and it would be then unclear what should happen.

The downside is that dconf-editor and `gsettings` command do not really work other than for schemas leaked into the environment by GNOME Shell or your terminal program. The solution is to use `nix-shell`:

```
nix-shell -I "nixpkgs=channel:nixos-unstable" -p glib gnome.mutter --run 'XDG_DATA_DIRS=$GSETTINGS_SCHEMAS_PATH gsettings get org.gnome.mutter overlay-key'
```

See https://github.com/NixOS/nixpkgs/issues/33277 for more info and a script you can use to extract schema paths from your globally installed software.
