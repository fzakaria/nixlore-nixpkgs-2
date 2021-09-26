From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nextcloud.home on different drive than nix store
Date: Sun, 26 Sep 2021 21:04:17 +0000
Message-ID: <139469.c927370446@nixpkgs.nixlore.dev>
In-Reply-To: <139469@nixpkgs.nixlore.dev>
References: <139469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139469#issuecomment-927370446
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incase someone stumbles over this:
```
systemd.services = {
  phpfpm-nextcloud.serviceConfig.ProtectHome = pkgs.lib.mkForce "tmpfs";
  phpfpm-nextcloud.serviceConfig.BindPaths = [ "/home/nextcloud" ];
};
```
makes only the "nextcloud" directory accessible to the service not all directories in home
