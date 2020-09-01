From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks: init udev rules and module
Date: Tue, 01 Sep 2020 06:24:57 +0000
Message-ID: <96831.rc480868824@nixpkgs.nixlore.dev>
In-Reply-To: <96831@nixpkgs.nixlore.dev>
References: <96831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96831#discussion_r480868824
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/numworks.nix b/nixos/modules/services/misc/numworks.nix
> @@ -0,0 +1,28 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.numworks;
> +in {
> +
> +  ###### interface
> +
> +  options = {

Seems adding a module for this is overkill. There are a lot of hardware-related packages that come with `udev` rules, where we ask people to just put it in `services.udev.packages`.
