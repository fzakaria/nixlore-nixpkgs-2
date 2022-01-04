From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 12:49:14 +0000
Message-ID: <153426.rc778056254@nixpkgs.nixlore.dev>
In-Reply-To: <153426.rc778025630@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.rc778025630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778056254
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -148,9 +164,28 @@ in {
>  
>      # PipeWire depends on DBUS but doesn't list it. Without this booting
>      # into a terminal results in the service crashing with an error.
> +    systemd.services.pipewire.bindsTo = [ "dbus.service" ];

Maybe. As it is now, I've just copied what was previously done for `systemd.user.pipewire`.
