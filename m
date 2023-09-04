From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Mon, 04 Sep 2023 16:05:25 +0000
Message-ID: <242098.c1705491698@nixpkgs.nixlore.dev>
In-Reply-To: <242098@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#issuecomment-1705491698
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have only preserved `nix.nixPath`, which was already somewhat redundant. It sets the environment instead of `/etc/nix/nix.conf`

Yeah I guess its just kind of confusing. If someone sets the value of that variable to something but disables channels, it actually just has no effect. I wasn't aware of the distinction. Would it really be so bad to default the nix-path setting to whatever nixPath is in the event where channels are disabled?

Alternatively, maybe we should make it an error to set nixPath at all when channels are disabled.

Or maybe its just fine to have different settings for the environment variable and the nix.conf setting, as long as my nix PR is merged.
