From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Sun, 29 May 2022 17:50:19 +0000
Message-ID: <151082.c1140495393@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#issuecomment-1140495393
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jackinloadup I think ElvishJerricco's problem was unrelated to this PR.

`nixos-rebuild build-vm` should just work. If your configuration isn't quite compatible with the default vm variant of your configuration, you may have to add some overrides in the `virtualisation.vmVariant` option. It takes any NixOS option; for example: `virtualisation.vmVariant.services.nginx.enable = lib.mkForce false;`

If you know of a realistic option that needs to be overridden for `nixos-rebuild build-vm`, it'd be great to add it to the manual.
