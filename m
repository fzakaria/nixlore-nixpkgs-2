From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer: desktop file not working
Date: Tue, 05 Jan 2021 03:25:45 +0000
Message-ID: <105094.c754365887@nixpkgs.nixlore.dev>
In-Reply-To: <105094@nixpkgs.nixlore.dev>
References: <105094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105094#issuecomment-754365887
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I got this to run is by wrapping the script that TeamViewer calls with the desktop file.

```bash
$ cat /nix/store/i2xadrc8bzdyi6csnwrpwhxv7x3xa0lx-teamviewer-15.8.3/share/applications/com.teamviewer.TeamViewer.desktop
[Desktop Entry]
Version=1.0
Encoding=UTF-8
Type=Application
Categories=Network;

Name=TeamViewer
Comment=Remote control and meeting solution.
Exec=/nix/store/i2xadrc8bzdyi6csnwrpwhxv7x3xa0lx-teamviewer-15.8.3/share/teamviewer/tv_bin/script/teamviewer
```

So I've created an overlay that fixes that till the PR is approved.

```nix
{ teamviewer }:
teamviewer.overrideAttrs (oldAttrs: {
  installPhase = oldAttrs.installPhase + ''
    wrapQtApp $out/share/teamviewer/tv_bin/script/teamviewer
  '';
})
```
