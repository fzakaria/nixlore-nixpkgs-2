From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch to specialisation does not work
Date: Sun, 21 Nov 2021 15:45:42 +0000
Message-ID: <92999.c974841273@nixpkgs.nixlore.dev>
In-Reply-To: <92999@nixpkgs.nixlore.dev>
References: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999#issuecomment-974841273
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So current solution to add `specialisations` support to `systemd-boot` in stable 21.05
```nix
{
	imports = [
		<nixos-unstable/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix>
	];
	disabledModules = [
		"system/boot/loader/systemd-boot/systemd-boot.nix"
	];
}
```
