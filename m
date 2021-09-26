From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nextcloud.home on different drive than nix store
Date: Sun, 26 Sep 2021 11:47:12 +0000
Message-ID: <139469.c927291592@nixpkgs.nixlore.dev>
In-Reply-To: <139469@nixpkgs.nixlore.dev>
References: <139469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139469#issuecomment-927291592
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure the issue is that `phpfpm` has `ProtectHome = true;`. If you add this to your configuration does it work?
```
systemd.services.phpfpm-nextcloud.serviceConfig.ProtectHome = pkgs.lib.mkForce false;
```
