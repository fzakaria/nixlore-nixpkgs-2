From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Fri, 03 Jun 2022 00:01:52 +0000
Message-ID: <168092.rc888504908@nixpkgs.nixlore.dev>
In-Reply-To: <168092.rc888358974@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev> <168092.rc888358974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#discussion_r888504908
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
> @@ -0,0 +1,30 @@
> [...]
> +    environment.systemPackages = with pkgs; [ cloudflare-warp ];
> +
> +    systemd = {
> +      packages = [ pkgs.cloudflare-warp ];
> +      services.warp-svc = {
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          StateDirectory = "cloudflare-warp";

Now I get it, I just checked some examples of modules and now it's clear of what is expected.
