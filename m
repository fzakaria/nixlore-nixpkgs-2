From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Sat, 01 Apr 2023 06:30:34 +0000
Message-ID: <224042.rc1155066073@nixpkgs.nixlore.dev>
In-Reply-To: <224042.patch.e4246ae1e7f7@nixpkgs.nixlore.dev>
References: <224042@nixpkgs.nixlore.dev> <224042.patch.e4246ae1e7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042#discussion_r1155066073
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -128,6 +128,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The [services.unifi-video.openFirewall](#opt-services.unifi-video.openFirewall) module option default value has been changed from `true` to `false`. You will need to explicitly set this option to `true`, or configure your firewall.
>  
> +- The option `i18n.inputMethod.fcitx5.enableRimeData` has been removed. Default RIME data is now included in `fcitx5-rime` by default, and can be customized using `fcitx5-rime.override { rimeData = [ package1, package2, ... ]; }`

The option `i18n.inputMethod.fcitx5.enableRimeData` has been removed. Default RIME data `pkgs.rime-data` is now included in `fcitx5-rime` by default, and can be customized using `fcitx5-rime.override { rimeData = [ pkgs.rime-data, package2, ... ]; }`
Explicit default rime data as `pkgs.rime-data` to avoid confusion and to ease migration.
