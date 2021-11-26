From: "jwoudenberg" <jwoudenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: make config path configurable
Date: Fri, 26 Nov 2021 20:24:10 +0000
Message-ID: <131356.c980410147@nixpkgs.nixlore.dev>
In-Reply-To: <131356@nixpkgs.nixlore.dev>
References: <131356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131356#issuecomment-980410147
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there! Just spotted this issue when I was looking for a way to try something similar.

I understand why we want adguardhome to own and manage this file and I'm not looking to manage it declaratively in Nix. Instead I'd like to store the yaml file in a special directory where I put all state files I need to back up.

Copying the configuration file in a pre-script wouldn't work for me, because then if adguardhome makes changes to the file those aren't synced back to the original file in the backup location. I guess I could run a script that periodically syncs it back, but if I could avoid that I'd prefer it. I tried symbolically linking the file into place in a pre-script, but for some adguardhome doesn't seem to accept that, and gives me the setup wizard when I start it with a symlink in place.

Do you feel this use case would warrant reconsidering adding a configPath option, maybe with a description specifying a writable path should be provided?
