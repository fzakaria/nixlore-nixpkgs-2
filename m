From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Fri, 15 Jan 2021 12:38:24 +0000
Message-ID: <100155.c760918422@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-760918422
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I then manually edited nixos/modules/services/networking/smokeping.nix and modified the default of services.smokeping.hostName to be config.networking.fqdn (cause I assume that'd be a location where people would use this option)

Interesting... I haven't confirmed this yet but after thinking a bit about this it might/should be due to the lack of using `defaultText` (assuming the `configuration.nix` man page (etc.) is built without considering `networking.*` - not sure if that's the case though)?
**Update:** Even with `defaultText` the evaluation for `nix-build nixos/release.nix -A manual.x86_64-linux` still fails... :o
**Update2:** Nvm, the default value of `services.smokeping.hostName` is used for other defaults in the smokeping module (that's why `defaultText` isn't enough).
