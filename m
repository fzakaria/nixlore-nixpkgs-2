From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix a display-manager race condition
Date: Mon, 09 Aug 2021 21:34:54 +0000
Message-ID: <133204.c895566420@nixpkgs.nixlore.dev>
In-Reply-To: <133204@nixpkgs.nixlore.dev>
References: <133204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133204#issuecomment-895566420
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDDM and LightDM work OOTB with these changes, however I have the following issue with GDM:

```console
> systemctl status gdm.service 
● gdm.service - GNOME Display Manager
     Loaded: error (Reason: Unit gdm.service failed to load properly: File exists.)
     Active: inactive (dead)

Aug 09 23:31:08 kirby systemd[1]: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation.
```

Could be related to https://github.com/NixOS/nixpkgs/issues/108672.
