From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp configuration cannot easily get access to xsession start scripts
Date: Tue, 29 Jun 2021 20:29:33 +0000
Message-ID: <126265.c870894360@nixpkgs.nixlore.dev>
In-Reply-To: <126265@nixpkgs.nixlore.dev>
References: <126265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126265#issuecomment-870894360
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sydneymeyer Thanks, I confirmed that also fixes it for me. And it lead me to investigate further. I figured out that GNOME sets `services.xserver.updateDbusEnvironment` which translates to `${lib.getBin pkgs.dbus}/bin/dbus-update-activation-environment --systemd --all` in the [xsession start script](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/nixos/modules/services/x11/display-managers/default.nix#L421).

So changing it to something like this fixes the problem:

```nix
{
  services.xrdp.defaultWindowManager = "${pkgs.writeScript "xrdp-xsession-gnome" ''
    ${pkgs.gnome3.gnome-shell}/bin/gnome-shell &
    waitPID=$!
    ${lib.getBin pkgs.dbus}/bin/dbus-update-activation-environment --systemd --all
    test -n "$waitPID" && wait "$waitPID"
    /run/current-system/systemd/bin/systemctl --user stop graphical-session.target
    exit 0
  ''}";
}
```

It seems like a good way forward would be to expose the already created xsession scripts in a way that they could be used by xrdp. Or, update xrdp docs to recommend a login manager that can detect them.
