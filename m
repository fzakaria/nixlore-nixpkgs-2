From: "ManoftheSea" <ManoftheSea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Fri, 10 Feb 2023 03:51:52 +0000
Message-ID: <158025.c1425136496@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1425136496
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this on nixos-22.11.  With nixos config, I have "programs.sway.enable = true", but I don't get a "/etc/pam.d/swaylock" configuration.  I am also using home manager, with "wayland.windowManager.sway".

I attempted to add "security.pam.services.swaylock = {}" to nixos configuration as mentioned above, but I do not see a change in /etc/pam.d nor swaylock.  Copying /etc/pam.d/login to /etc/pam.d/swaylock allows success.  I believe this is because swaylock ends up using "other", which is just set to "warn and deny"

[later update] "security.pam.services.swaylock = {}" does work on a system without a conflicting manually created "/etc/pam.d/swaylock"
