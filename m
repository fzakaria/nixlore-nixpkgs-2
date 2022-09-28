From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Xfce4-time-out-plugin
Date: Wed, 28 Sep 2022 10:23:51 +0000
Message-ID: <193299.c1260701506@nixpkgs.nixlore.dev>
In-Reply-To: <193299@nixpkgs.nixlore.dev>
References: <193299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193299#issuecomment-1260701506
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for now I'm using this derivation I created and it works

```nix
{ lib, mkXfceDerivation, gtk3, libxfce4ui, libxfce4util, xfce4-panel, xfconf }:

mkXfceDerivation {
  category = "panel-plugins";
  pname = "xfce4-time-out-plugin";
  version = "1.1.2";
  rev-prefix = "xfce4-time-out-plugin-";
  odd-unstable = false;
  sha256 = "sha256-xfkQjlUfvm0YXs3bRJD4W/71VkaPq3Y+cDFVNiL/bjc=";

  buildInputs = [
    gtk3 libxfce4ui libxfce4util xfce4-panel xfconf
  ];

  meta = with lib; {
    description = "Xfce panel plugin acts like pomodoro";
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ ] ++ teams.xfce.members;
  };
}
```
