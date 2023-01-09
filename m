From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.9.9 -> 0.9.21, xorgxrdp: 0.2.9 -> 0.9.19
Date: Mon, 09 Jan 2023 16:16:29 +0000
Message-ID: <209509.c1375892749@nixpkgs.nixlore.dev>
In-Reply-To: <209509@nixpkgs.nixlore.dev>
References: <209509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209509#issuecomment-1375892749
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also now it seems I have now to put `startwm.sh` into `/etc/xrdp/startwm.sh` for the desktop-manager to start.
@chvp is this an issue you want to address later?

```nix
  environment.etc."xrdp/startwm.sh" = {
    text = ''
      ${pkgs.runtimeShell}
      . /etc/profile
      ${pkgs.xfce.xfce4-session}/bin/xfce4-session
     '';
    mode = "755";
  };
```
