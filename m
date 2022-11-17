From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dbus: Clean up
Date: Thu, 17 Nov 2022 18:50:00 +0000
Message-ID: <201647.rc1025575589@nixpkgs.nixlore.dev>
In-Reply-To: <201647.rc1025569172@nixpkgs.nixlore.dev>
References: <201647@nixpkgs.nixlore.dev> <201647.rc1025569172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201647#discussion_r1025575589
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -102,10 +82,12 @@ in
> [...]
> -    systemd.packages = [ pkgs.dbus.daemon ];
> +    systemd.packages = [
> +      pkgs.dbus
> +    ];
>  
>      security.wrappers.dbus-daemon-launch-helper = {
> -      source = "${pkgs.dbus.daemon}/libexec/dbus-daemon-launch-helper";
> +      source = "${lib.getBin pkgs.dbus}/libexec/dbus-daemon-launch-helper";

It is not.
