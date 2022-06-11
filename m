From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Sat, 11 Jun 2022 16:21:32 +0000
Message-ID: <173937.rc895043016@nixpkgs.nixlore.dev>
In-Reply-To: <173937.patch.49834aef6c3c@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.patch.49834aef6c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r895043016
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -0,0 +1,33 @@
> [...]
> +  options.programs.openvpn3 = {
> +    enable = mkEnableOption "openvpn3 client";
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.dbus.packages = [
> +      pkgs.openvpn3
> +    ];

Might as well be consistent.
```suggestion
    services.dbus.packages = with pkgs; [
      openvpn3
    ];
```
