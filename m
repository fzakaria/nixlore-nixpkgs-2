From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Thu, 15 Apr 2021 00:07:27 +0000
Message-ID: <119443.rc613662002@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.f1b36d19fda8@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.f1b36d19fda8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613662002
X-GitHub-Login: aanderse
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

Sometimes you **must** do this because the software won't work without it. Those circumstances are **very** unfortunate.

https://github.com/akhilrex/podgrab/blob/3179a875b8b638fb86d0e829d12a9761c1cd7f90/.env#L2
https://github.com/akhilrex/podgrab/blob/afd1696bfeb13949d18514f6138f98eaa144d292/db/db.go#L20

Maybe *something* like this would work:

```
systemd.services.podgrab = {
  environment = {
    DATA = "${pkgs.podgrab}/share/assets";
    CONFIG = "/var/lib/podgrab";
  };
  serviceConfig = {
    WorkingDirectory = "${pkgs.podgrab}/share";
  };
};

```

Please do what research you can to see how to avoid linking anything into this path (ie. the `client` directory).
