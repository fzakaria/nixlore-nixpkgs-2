From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add support for geolocation databases
Date: Wed, 19 Jul 2023 06:29:04 +0000
Message-ID: <244129.c1641493463@nixpkgs.nixlore.dev>
In-Reply-To: <244129@nixpkgs.nixlore.dev>
References: <244129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244129#issuecomment-1641493463
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the unit file work in that case?

probably not, see <https://discourse.nixos.org/t/how-to-start-systemd-services-provided-by-packages-installed-through-nix-on-an-alien-distro/23056>

> Maybe adding a nixos module instead is a better choice.

I agree that a nixos module is better. But it doesn't conflict with shipping a systemd service. For example, the v2ray module and the sing-box module both use the systemd service from upstream:

https://github.com/NixOS/nixpkgs/blob/dfcc258054145d563bae98ffd7f69cc9bb21c81e/nixos/modules/services/networking/v2ray.nix#L88

https://github.com/NixOS/nixpkgs/blob/dfcc258054145d563bae98ffd7f69cc9bb21c81e/nixos/modules/services/networking/sing-box.nix#L55
