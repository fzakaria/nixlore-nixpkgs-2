From: "alaviss" <alaviss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks with `DBusActivatable=true` fail to start through menu
Date: Fri, 09 Dec 2022 06:25:53 +0000
Message-ID: <138956.c1343907051@nixpkgs.nixlore.dev>
In-Reply-To: <138956@nixpkgs.nixlore.dev>
References: <138956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138956#issuecomment-1343907051
X-GitHub-Login: alaviss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my fix for the issue if you use `dbus-broker`:

```nix
{ pkgs, ... }:

{
  systemd.packages = [
    (pkgs.writeTextFile {
      name = "flatpak-dbus-overrides";
      destination = "/etc/systemd/user/dbus-.service.d/flatpak.conf";
      text = ''
        [Service]
        ExecSearchPath=${pkgs.flatpak}/bin
      '';
    })
  ];
}
```

This "solution" is based on the fact `dbus-broker` launch services via systemd using transient units with prefix `dbus-`.

`systemd` however does not have `flatpak` in its `PATH` and these transient units do not have them specified either.

The drop-in is used to point systemd to where it could find flatpak.

**EDIT**: Updated to not use `systemd.services` as it injects environment variables override that may break other applications.
