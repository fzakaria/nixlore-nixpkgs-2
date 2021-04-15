From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Thu, 15 Apr 2021 00:01:53 +0000
Message-ID: <119443.rc613660289@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.f1b36d19fda8@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.f1b36d19fda8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613660289
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -0,0 +1,50 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.podgrab = {
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        mkdir -p /var/lib/podgrab/

This is redundant (see `StateDirectory`) and should be removed
