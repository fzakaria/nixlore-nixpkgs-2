From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 14:12:10 +0000
Message-ID: <153426.rc778109768@nixpkgs.nixlore.dev>
In-Reply-To: <153426.rc778025630@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.rc778025630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778109768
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

Maybe @nglen would like to do that, as original author of this code and comment? :D

_References: https://github.com/NixOS/nixpkgs/commit/888c1fbf96c3c167d2216f4451438a335c1c547b, https://github.com/NixOS/nixpkgs/commit/f6745d06f5dc6c357e9bc101f524a5ced3562921_
