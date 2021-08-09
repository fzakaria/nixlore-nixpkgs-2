From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix a display-manager race condition
Date: Mon, 09 Aug 2021 22:41:50 +0000
Message-ID: <133204.c895598715@nixpkgs.nixlore.dev>
In-Reply-To: <133204@nixpkgs.nixlore.dev>
References: <133204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133204#issuecomment-895598715
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SDDM and LightDM work OOTB with these changes, however I have the following issue with GDM:
> 
> ```
> > systemctl status gdm.service 
> ● gdm.service - GNOME Display Manager
>      Loaded: error (Reason: Unit gdm.service failed to load properly: File exists.)
>      Active: inactive (dead)
> 
> Aug 09 23:31:08 kirby systemd[1]: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation.
> ```
> 
> Could be related to #108672.

made a pr which fixes that #133304
all the services use the `display-manager.service` service instead of dmname.service
