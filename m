From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Fri, 15 Apr 2022 06:20:57 +0000
Message-ID: <163226.rc851084056@nixpkgs.nixlore.dev>
In-Reply-To: <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev> <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r851084056
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/persistent-evdev.nix b/nixos/modules/services/misc/persistent-evdev.nix
> @@ -0,0 +1,73 @@
> [...]
> +    }}
> +  '';
> +in
> +{
> +  options.services.persistent-evdev = {
> +    enable = mkEnableOption "virtual input devices that persist even if the backing device is hotplugged";
> +
> +    cacheDir = mkOption {

prefer systemd `CacheDirectory` over manually handling these where possible. if the cache has to be moved out of `/var/cache/persistent-evdev` a systemd bind mount can be used.
