From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd device-timeout settings are not congruent
Date: Thu, 28 Jan 2021 15:15:51 +0000
Message-ID: <110916.c769154584@nixpkgs.nixlore.dev>
In-Reply-To: <110916@nixpkgs.nixlore.dev>
References: <110916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110916#issuecomment-769154584
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our activation script apparently does more than just invoking `systemctl daemon-reload` - it also traverses over the list of mounts. When mount options are changed, `systemctl reload $foo.mount` is also invoked: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L311

I propose tracing this a bit, and seeing if the behaviour is correct or not.
