From: "ndarilek" <ndarilek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Tue, 18 Mar 2025 02:09:39 +0000
Message-ID: <180175.c2731401156@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2731401156
X-GitHub-Login: ndarilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting the same issue here. Adding `systemd.services.tailscaled.after = [ "systemd-networkd-wait-online.service" ];` fixed it for me too.
