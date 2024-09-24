From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Tue, 24 Sep 2024 20:23:54 +0000
Message-ID: <180175.c2372305193@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2372305193
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it really fixes the underlying problem (`nm-online -s` misbehaviour in the presence of the tailscale network device), but `systemd.services.tailscaled.after = ["NetworkManager-wait-online.service"]` certainly stops nixos-rebuild hanging for me.
