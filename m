From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 11:55:24 +0000
Message-ID: <153426.rc778025630@nixpkgs.nixlore.dev>
In-Reply-To: <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778025630
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -148,9 +164,28 @@ in {
>  
>      # PipeWire depends on DBUS but doesn't list it. Without this booting
>      # into a terminal results in the service crashing with an error.
> +    systemd.services.pipewire.bindsTo = [ "dbus.service" ];

Is this something that could be upstreamed?
