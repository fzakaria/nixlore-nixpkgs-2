From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Thu, 15 Apr 2021 16:20:14 +0000
Message-ID: <119443.rc614212377@nixpkgs.nixlore.dev>
In-Reply-To: <119443.rc613662002@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.rc613662002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r614212377
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.podgrab = {
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        mkdir -p /var/lib/podgrab/
> +        rm -f /var/lib/podgrab/{client,webassets}
> +        ln -s ${pkgs.podgrab}/share/{client,webassets} /var/lib/podgrab/

That seems to work, thank you for checking it out :slightly_smiling_face:
