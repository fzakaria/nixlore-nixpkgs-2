From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arianna: init at 1.0.0
Date: Fri, 28 Apr 2023 14:48:12 +0000
Message-ID: <226105.c1527681811@nixpkgs.nixlore.dev>
In-Reply-To: <226105@nixpkgs.nixlore.dev>
References: <226105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226105#issuecomment-1527681811
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not completely sure whether a `wrapGAppsHook`  (and/or possibly something else) is needed here. I just know that Qt internally uses Gtk on some systems for some things, so adding the hook was kind of a shot in the dark that turned out to work (on first launch) in my fresh gnome-vm (`nixos-rebuild build-vm -I nixos-config=gnome-vm.nix -I nixpkgs=.` with
```
{ pkgs, ... }:{
  environment.systemPackages = [ pkgs.arianna ];
  services.xserver.desktopManager.gnome.enable = true;
  services.xserver.enable = true;
  users.users.foo = {
    isNormalUser = true;
    password = "foo";
  };
}
```
). But since this doesn't work for @felschr, this might need further investigation. I guess it's possible that thumbnail generation on Gnome only works with the hook, but if it failed once it isn't attempted again, but it also might be something else entirely.

I will try your PR later.
