From: "Lerrrtaste" <Lerrrtaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No GSettings schemas are installed on the system (pkgs.onlykey)
Date: Sun, 07 Aug 2022 16:30:30 +0000
Message-ID: <181500.c1207442328@nixpkgs.nixlore.dev>
In-Reply-To: <181500@nixpkgs.nixlore.dev>
References: <181500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181500#issuecomment-1207442328
X-GitHub-Login: Lerrrtaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would guess it needs to use wrapGAppsHook as nativeBuildInputs but I have no idea how/where to add that.
> 
> Have you cloned nixpkgs? Did you find the nix file where the package recipe is defined?

Yes, the [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/onlykey/default.nix) uses node2nix which I do not really understand. It doesn't look like other .nix files. According to this [wiki page](https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats#GLib-GIO-Message:_Using_the_.27memory.27_GSettings_backend._Your_settings_will_not_be_saved_or_shared_with), wrapGAppsHook can be added like in [this pr](https://github.com/NixOS/nixpkgs/pull/24617/files). But I can't find `buildInputs`, the `preFixup` hook or even just the `mkDerivation` part where it is supposed to be added.
