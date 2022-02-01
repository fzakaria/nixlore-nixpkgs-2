From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SwayNotificationCenter: init at 0.3
Date: Tue, 01 Feb 2022 02:18:46 +0000
Message-ID: <154259.c1026415907@nixpkgs.nixlore.dev>
In-Reply-To: <154259@nixpkgs.nixlore.dev>
References: <154259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154259#issuecomment-1026415907
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM on the package. To get it to work I have to add it to 3 lines to get dbus to register and without it installed to systemPackages I get the error `COULD NOT FIND CSS FILE! REINSTALL THE PACKAGE!` Can you add a module in `nixos/modules/programs/`?
```nix
{
    environment.systemPackages = [ swaynotificationcenter ];
    services.dbus.packages = [ swaynotificationcenter ];
    systemd.packages = [ swaynotificationcenter ];
}
```
