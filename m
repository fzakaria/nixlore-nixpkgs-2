From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 15 Dec 2022 14:19:40 +0000
Message-ID: <192285.rc1049697049@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049098081@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049098081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1049697049
X-GitHub-Login: illdefined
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

Multiple vhosts could be relevant if the media proxy is run on a separate domain name, but I don’t think it is possible to serve multiple domains from the same Akkoma instance.
