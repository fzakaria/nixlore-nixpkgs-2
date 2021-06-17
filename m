From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hqplayerd: init
Date: Thu, 17 Jun 2021 01:28:52 +0000
Message-ID: <126798.rc653160794@nixpkgs.nixlore.dev>
In-Reply-To: <126798.rc651419603@nixpkgs.nixlore.dev>
References: <126798@nixpkgs.nixlore.dev> <126798.rc651419603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126798#discussion_r653160794
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/hqplayerd.nix b/nixos/modules/services/audio/hqplayerd.nix
> @@ -0,0 +1,62 @@
> [...]
> +      services.hqplayerd = {
> +        wantedBy = [ "multi-user.target" ];
> +        preStart = pkgs.writeShellScript "hqplayerd-pre-start" ''
> +          # 2021-06-13
> +          # yes, this sucks. No, there's no way to get around it.
> +          # I've emailed the person who develops this asking for it to be
> +          # possible to set make it use `/var/lib` instead of `/var`.
> +          mkdir -p /var/hqplayer/{home,web}

Ha. Ok cool 👍
