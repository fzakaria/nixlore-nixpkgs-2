From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 13:22:06 +0000
Message-ID: <192285.rc1049633924@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049098081@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049098081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049633924
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +            if isAbsolutePath web.http.ip
> +              then "http://unix:${web.http.ip}"
> +              else if hasInfix ":" web.http.ip
> +                then "http://[${web.http.ip}]:${toString web.http.port}"
> +                else "http://${web.http.ip}:${toString web.http.port}";
> +
> +          proxyWebsockets = true;
> +          recommendedProxySettings = true;

I think it would. However, I would like to suggest considering a different possibility:

Can we make `cfg.nginx` a bool and instruct users to do overrides directly in `nginx.virtualHosts.${theDomainName}`? Do you foresee multiple vhosts per akkoma instance in the future? (In this case overriding settings set here will require using `mkForce`, but that's probably actually desired.)
