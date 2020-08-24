From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassx-community: Text and images are cut-off
Date: Mon, 24 Aug 2020 12:41:07 +0000
Message-ID: <95749.c679102516@nixpkgs.nixlore.dev>
In-Reply-To: <95749@nixpkgs.nixlore.dev>
References: <95749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95749#issuecomment-679102516
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @turion,

For now I just apply that hot-fix for myself by setting `environment.variables`. I agree that we should wait for others to have this same issue before merging any kind fix into nixpkgs.

These are the only QT related variables set before using a fix:
```
> env | grep '^QT'
QTWEBKIT_PLUGIN_PATH=/home/tom/.nix-profile/lib/mozilla/plugins/:/etc/profiles/per-user/tom/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
QT_PLUGIN_PATH=/home/tom/.nix-profile/lib/qt4/plugins:/home/tom/.nix-profile/lib/kde4/plugins:/etc/profiles/per-user/tom/lib/qt4/plugins:/etc/profiles/per-user/tom/lib/kde4/plugins:/nix/var/nix/profiles/default/lib/qt4/plugins:/nix/var/nix/profiles/default/lib/kde4/plugins:/run/current-system/sw/lib/qt4/plugins:/run/current-system/sw/lib/kde4/plugins
```
They don't seem to be very relevant
