From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Sat, 22 Jul 2023 04:35:53 +0000
Message-ID: <237978.c1646453308@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1646453308
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related to discoveries [here](https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1646373750) and [here](https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1646352449) at least worth checking out.

Seems to be not solved for me with codium on 1.80.1.23194 with the mentioned bug from @Kiskae if it is/was not a mix of both issues.

Will try [this](https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1037372237) for vscodium with the [most promising option](https://github.com/NixOS/nixpkgs/issues/159267#issuecomment-1646352449) (resetting NIXOS_OZONE_WL and adding --use-gl=desktop) for codium and report back. Also planning in switching back for testing to vscode shortly (maybe a day or a few) to see if there are differences.

What I currently use (in home.packages):
```
    # https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1646453308
    (pkgs.writeShellApplication {
      name = "codium-237978";
      text = "env -u NIXOS_OZONE_WL ${config.programs.vscode.package}/bin/codium --use-gl=desktop";
    })
    (pkgs.makeDesktopItem {
      name = "VSCodium";
      exec = "codium-237978";
      desktopName = "VSCodium";
    })
```
different name to avoid bin name-collision, desktop-file duplicates at least in rofi but that's okay for temp-fix for me.
