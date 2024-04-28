From: "ibrokemypie" <ibrokemypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a generic Wayland session wrapper script for login managers
Date: Sun, 28 Apr 2024 05:41:01 +0000
Message-ID: <109546.c2081340956@nixpkgs.nixlore.dev>
In-Reply-To: <109546@nixpkgs.nixlore.dev>
References: <109546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109546#issuecomment-2081340956
X-GitHub-Login: ibrokemypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any updates on this? I am running into an issue with my own setup where waybar, which has systemd.enable=true and systemd.target="sway-session.target" tracking the sway target created by wayland.windowManager.sway.systemd.enable = true;, gets stuck in a bootloop if I exit sway, and eventually gives up relaunching, causing a second boot of sway to get no waybar.

This issue is described over here https://github.com/Alexays/Waybar/issues/1371 and relates to sway not closing its session. 

Of note is the suggestion to use uwsm https://github.com/Vladimir-csp/uwsm which sounds like it could solve this issue entirely if it were used by nix?


Also, referencing https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-1864855055 as it is related
