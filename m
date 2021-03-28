From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate.nix: write /etc/updatedb.conf
Date: Sun, 28 Mar 2021 20:26:24 +0000
Message-ID: <117890.c808954216@nixpkgs.nixlore.dev>
In-Reply-To: <117890@nixpkgs.nixlore.dev>
References: <117890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117890#issuecomment-808954216
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs.findutils` ignores `/etc/updatedb.conf` and has less/other CLI options

I see. Then there shouldn't be any change necessary, since the `environment` attribute set of the systemd service is already defined only if `mlocate` is not the implementation used:

https://github.com/doronbehar/nixpkgs/blob/1f77a4c8c74bbe896053994836790aa9bf6dc5ba/nixos/modules/misc/locate.nix#L221
