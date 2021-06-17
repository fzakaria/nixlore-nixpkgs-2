From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hqplayerd: init
Date: Thu, 17 Jun 2021 01:28:33 +0000
Message-ID: <126798.rc653160712@nixpkgs.nixlore.dev>
In-Reply-To: <126798.patch.05cba47810d3@nixpkgs.nixlore.dev>
References: <126798@nixpkgs.nixlore.dev> <126798.patch.05cba47810d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126798#discussion_r653160712
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/hqplayerd.nix b/nixos/modules/services/audio/hqplayerd.nix
> @@ -0,0 +1,62 @@
> [...]
> +    services.udev.packages = [ pkg ];
> +
> +    systemd = {
> +      packages = [ pkg ];
> +
> +      services.hqplayerd = {
> +        wantedBy = [ "multi-user.target" ];
> +        preStart = pkgs.writeShellScript "hqplayerd-pre-start" ''

`preStart` is already wrapped in a script.
