From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Wed, 10 Jan 2024 23:58:03 +0000
Message-ID: <231684.rc1448119636@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1448119636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,406 @@
> [...]
> +        # https://docs.pretalx.org/administrator/installation.html#step-7-ssl
> +        extraConfig = ''
> +          gzip off;
> +          more_set_headers Referrer-Policy same-origin;
> +          more_set_headers X-Content-Type-Options nosniff;
> +        '';
> +        locations."/" = {
> +          proxyPass = "http://unix:/run/pretalx/pretalx.sock";

```suggestion
          proxyPass = "http://pretalx";
```

nginx does not like that
```
2024/01/11 00:59:14 [emerg] 778#778: invalid URL prefix in /etc/nginx/nginx.conf:135
```
