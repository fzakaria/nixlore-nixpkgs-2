From: "jackschu" <jackschu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxClient --vmsvga fails
Date: Sat, 13 May 2023 18:35:46 +0000
Message-ID: <147971.c1546727283@nixpkgs.nixlore.dev>
In-Reply-To: <147971@nixpkgs.nixlore.dev>
References: <147971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147971#issuecomment-1546727283
X-GitHub-Login: jackschu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this on 22.11, same behavior re clipboard working but vmsvga is not


Update:
`VBoxClient --verbose --vmsvga -f` fails if services.xserver.displayManager.gdm.enable = true; 
but passes without this setting (falling back to lightdm) so this is a decent workaround for those trying to get guest tools to cooperate inside if nixos

ie setting services.xserver.displayManager.gdm.enable to false in my configuration.nix and restarting the vm did it for me
