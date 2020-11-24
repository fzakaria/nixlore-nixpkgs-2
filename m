From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: fix typo in udev rule syntax
Date: Tue, 24 Nov 2020 13:44:05 +0000
Message-ID: <104734.rc529554483@nixpkgs.nixlore.dev>
In-Reply-To: <104734.rc529189614@nixpkgs.nixlore.dev>
References: <104734@nixpkgs.nixlore.dev> <104734.rc529189614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104734#discussion_r529554483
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

https://github.com/systemd/systemd/blob/cfb6197bc31eb6b2631dec7bf8d7a253e7891016/src/udev/udev-rules.c#L616 found the line where final assignment is disallowed for env!
