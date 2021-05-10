From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Mon, 10 May 2021 12:43:01 +0000
Message-ID: <91218.c836650752@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-836650752
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chaoflow that's unfortunately Sway specific (`xdg-desktop-portal-wlr ... [ERROR] - wayland: failed to connect to display`), see https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-820507505.

tl;dr: Adding both `exec dbus-update-activation-environment WAYLAND_DISPLAY` and `exec systemctl --user import-environment WAYLAND_DISPLAY` to your Sway configuration should fix it but we don't (yet) have a proper solution for Nixpkgs.
