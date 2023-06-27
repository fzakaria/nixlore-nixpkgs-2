From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME and Hyprland Incompatible on NixOS
Date: Tue, 27 Jun 2023 17:24:39 +0000
Message-ID: <239886.c1609938060@nixpkgs.nixlore.dev>
In-Reply-To: <239886@nixpkgs.nixlore.dev>
References: <239886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239886#issuecomment-1609938060
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea would be to have an override in the user unit that adds conditional execution to the service with `serviceConfig.ExecCondition = sh -c 'test "${XDG_CURRENT_DESKTOP:-none}" = "Gnome"'` for Gnome's portal and the same one for Hyprland (or something like that, I don't have a Gnome/Wayland system atm to test this on).

There's also `ConditionEnvironment = XDG_CURRENT_DESKTOP=gnome` but I don't remember when it gets evaluated and if it completely prevents the service from starting even if the condition became true (i.e. the unit is started/evaluated before XDG_CURRENT_DESKTOP is imported in systemd's environment).

edit: typo in `ConditionEnvironment`
