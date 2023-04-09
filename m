From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlpui: init at 1.5.0
Date: Sun, 09 Apr 2023 12:00:03 +0000
Message-ID: <188278.c1501112250@nixpkgs.nixlore.dev>
In-Reply-To: <188278@nixpkgs.nixlore.dev>
References: <188278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188278#issuecomment-1501112250
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so the package know uses the intrinisic defaults provided by the [tlp](https://search.nixos.org/packages?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=tlp) package. 
One thing to keep in mind for NixOS users is that if you're using tlp via the NixOS module [service.tlp](https://search.nixos.org/options?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=services.tlp), any changes you make to the `/etc/tlp.conf` file will be overwritten by NixOS with the values from [services.tlp.settings](https://search.nixos.org/options?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=services.tlp.settings) defined in your nix configuration every time you rebuild the system.

Also, there is still an issue with using `pkexec` for the sudo dialog.
