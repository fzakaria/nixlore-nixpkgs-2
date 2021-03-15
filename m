From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Mon, 15 Mar 2021 12:10:03 +0000
Message-ID: <114745.c799369360@nixpkgs.nixlore.dev>
In-Reply-To: <114745@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#issuecomment-799369360
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce the setup with a couple of fake units in a VM and the trick brltty is using seems to work: the final service is started at boot.

A final option would be to run systemd in debug mode and check the logs.
You can do that by adding `boot.kernelParams = [ "systemd.log_level=debug" ]; ` to the configuration.nix.
