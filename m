From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: unity account signup fails when firewall is enabled
Date: Tue, 13 Jun 2023 21:01:09 +0000
Message-ID: <223127.c1590020581@nixpkgs.nixlore.dev>
In-Reply-To: <223127@nixpkgs.nixlore.dev>
References: <223127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223127#issuecomment-1590020581
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, strange: I configured:
```
  # xdg_open should work in steam_run this way… well it’s not 
  # https://github.com/NixOS/nixpkgs/issues/160923
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
  };
```
**and rebooted** and now it works with the exactly same command (from flake) that was failing before. `xdg-open` also works now in `steam-run` and unityhub now opens the link as expected!

See also https://github.com/NixOS/nixpkgs/issues/237581 and https://github.com/NixOS/nixpkgs/issues/160923

But then I run indeed into an issue (I guess what you report right now) where the login page becomes blank: console (press F12, go to tab console) reveals that it tries to open `unityhub://login?...` and I get an error saying that this protocol in unknown. The workaround is to copy the url and type:
```
$ unityhub unityhub://login?…
```
to log-in… but the user experience is really bad ^^'
