From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BaGet package and service
Date: Sat, 08 Jan 2022 17:22:08 +0000
Message-ID: <154013.rc780687977@nixpkgs.nixlore.dev>
In-Reply-To: <154013.rc780686395@nixpkgs.nixlore.dev>
References: <154013@nixpkgs.nixlore.dev> <154013.rc780686395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154013#discussion_r780687977
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baget.nix b/nixos/modules/services/web-apps/baget.nix
> @@ -0,0 +1,104 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network.target" "network-online.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.baget}/bin/BaGet";
> +        WorkingDirectory = "/var/lib/baget";
> +        DynamicUser = true;
> +        PermissionsStartOnly = true;

yup! we just don't have the ability to use them with the `preStart` attribute (or not that we know of at least) :)
