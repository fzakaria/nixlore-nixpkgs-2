From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: device files for Brother DS-620 scanner owned by group "disk" despite udev rules
Date: Thu, 01 Oct 2020 13:22:50 +0000
Message-ID: <99221.c702131381@nixpkgs.nixlore.dev>
In-Reply-To: <99221@nixpkgs.nixlore.dev>
References: <99221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99221#issuecomment-702131381
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `sane` module defines `LD_LIBRARY_PATH` here:

https://github.com/NixOS/nixpkgs/blob/076860e0340a5e4a909b9a710e186508b14d1c90/nixos/modules/services/hardware/sane.nix#L29-L32

And then sets it as `config.environment.sessionVariables` here:

https://github.com/NixOS/nixpkgs/blob/076860e0340a5e4a909b9a710e186508b14d1c90/nixos/modules/services/hardware/sane.nix#L124

...so why aren't those present in my Gnome session? (further help appreciated!)
