From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 29 Apr 2023 22:36:38 +0000
Message-ID: <160923.c1528887717@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1528887717
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unode These things run under the `xdg-desktop-portal` systemd user service

Can you see if `systemd-run --user -t gio mime x-scheme-handler/https` correctly shows the default?

If not, you may need to make sure `XDG_DATA_DIRS`+`PATH` is correctly imported/set for systemd user scope (I did actually consider adding a `systemd.user.services.xdg-desktop-portal.path = lib.mkAfter [ "/run/current-system/sw" ]` to the xdg portal module in NixOS, so that the behavior is less surprising by default)
