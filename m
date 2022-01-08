From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BaGet package and service
Date: Sat, 08 Jan 2022 17:03:32 +0000
Message-ID: <154013.rc780686395@nixpkgs.nixlore.dev>
In-Reply-To: <154013.patch.74a88c4961fa@nixpkgs.nixlore.dev>
References: <154013@nixpkgs.nixlore.dev> <154013.patch.74a88c4961fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154013#discussion_r780686395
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

this was deprecated a while ago in favor of permission specifiers in `Exec*` lines. don't think there's a way to generate those with the systemd module though.
