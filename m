From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Mon, 12 Jun 2023 09:14:27 +0000
Message-ID: <236655.c1586929021@nixpkgs.nixlore.dev>
In-Reply-To: <236655@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#issuecomment-1586929021
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @getchoo, we intend to integrate bwrap on a per-instance basis upstream. 

One issue that needs to be solved in our impl as well as here is xdg-open. Flatpak does it using portals and proxying *some* dbus interfaces using `xdg-dbus-proxy`.

Also when I start the bwrapped launcher from this PR I get a warning that the data directory is at a temporary location. Relevant upstream code: https://github.com/PrismLauncher/PrismLauncher/blob/bfe7e3afed286de02dfc1ec4cc2b39f31972d295/launcher/ui/MainWindow.cpp#L1748-L1755
