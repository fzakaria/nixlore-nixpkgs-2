From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 21 Apr 2021 20:52:24 +0000
Message-ID: <119719.rc617868461@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615796391@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615796391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r617868461
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +          -P /run/seafile/server.pid \
> +          -p /run/seafile
> +        '';
> +        PIDFile = "/run/seafile/server.pid";
> +      };
> +      preStart = ''
> +        mkdir -p ${seafRoot}/{conf,data}
> +        mkdir -p ${dataDir}/library-template

During my tests I faced an error: systemd cannot create the directory if it already exists. Although I've not been able to pinpoint what was creating the directory.
There should be less `mkdir` now anyway.
