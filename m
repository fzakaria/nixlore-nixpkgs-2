From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: fix typo in udev rule syntax
Date: Tue, 24 Nov 2020 04:10:46 +0000
Message-ID: <104734.rc529189899@nixpkgs.nixlore.dev>
In-Reply-To: <104734.rc529189614@nixpkgs.nixlore.dev>
References: <104734@nixpkgs.nixlore.dev> <104734.rc529189614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104734#discussion_r529189899
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1246,7 +1246,7 @@ in
>              '';
>  
>              # Udev attributes for systemd to name the device and to create a .device target.
> -            systemdAttrs = n: ''NAME:="${n}", ENV{INTERFACE}:="${n}", ENV{SYSTEMD_ALIAS}:="/sys/subsystem/net/devices/${n}", TAG+="systemd"'';
> +            systemdAttrs = n: ''NAME:="${n}", ENV{INTERFACE}="${n}", ENV{SYSTEMD_ALIAS}="/sys/subsystem/net/devices/${n}", TAG+="systemd"'';

Oh, that's the NAME key, maybe it's different? Where is the documentation for this?
