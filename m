From: "GabTheBab" <GabTheBab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windscribe
Date: Mon, 17 Jun 2024 10:53:43 +0000
Message-ID: <158368.c2173072776@nixpkgs.nixlore.dev>
In-Reply-To: <158368@nixpkgs.nixlore.dev>
References: <158368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2173072776
X-GitHub-Login: GabTheBab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I added the files for etc into the windscribe package and modified the service file from Mullvad for windscribe. The files are now symlinked into /etc/windscribe, but the helper doesn't work as a systemd service. [windscribe-service.txt](https://github.com/user-attachments/files/15857196/windscribe-service.txt) EDIT: I just had to add pkgs.iptables to the path of the service unit. It works.

This method makes /etc/windscribe read only, as its a symlink to the nix store. The helper service needs to write there for the firewall to work.
