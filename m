From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Wed, 17 Jan 2024 23:58:36 +0000
Message-ID: <229235.c1897512848@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1897512848
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it turns out the issue was because cage starts the "caged" program in the root directory (/).

Thanks @thenbe, in my case I had `chromium` that was wanting to write out state to the `cwd`. `cd` to the homedir fixed my issue.

For context here's the kiosk code:

```
{ pkgs, lib, ... }:
let
  mouseUrl = "https://www.google.com/";
  regularUrl = "https://duckduckgo.com/";
  kioskProgram = pkgs.writeShellScript "kiosk.sh" ''
    cd /home/kiosk
    if [ -e /sys/class/input/mouse0 ]
    then
      ${lib.getExe pkgs.chromium} --ozone-platform=wayland --start-maximized --kiosk ${mouseUrl}
    else
      ${lib.getExe pkgs.chromium} --ozone-platform=wayland --start-maximized --kiosk ${regularUrl}
    fi
  '';
in
{
  users.users.kiosk = {
    isNormalUser = true;
    password = "changeme";
    extraGroups = [ "wheel" ];
  };
  services.cage = {
    enable = true;
    user = "kiosk";
    program = kioskProgram;
  };
}
```
