From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Wed, 01 Feb 2023 01:03:42 +0000
Message-ID: <213510.rc1092644625@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1090700799@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1090700799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1092644625
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/0001-Support-mixed-addr-configuration-for-PROXY-protocol-.patch b/pkgs/servers/http/nginx/0001-Support-mixed-addr-configuration-for-PROXY-protocol-.patch
> @@ -0,0 +1,58 @@
> [...]
> +From: Raito Bezarius <masterancpp@gmail.com>
> +Date: Mon, 30 Jan 2023 04:06:16 +0100
> +Subject: [PATCH] Support mixed addr configuration for PROXY protocol in HTTP
> + realip module
> +
> +This ensures that under `real_ip_header proxy_protocol`, if a request is
> +received on a `listen` block which do not contain `proxy_protocol`, it
> +is not rejected by NGINX.

Thinking out loud and trying some stuff:

- Without this patch, if you listen with proxy protocol, you can still be spoofed if you don't firewall properly the entering packets, and you trust blindly `$proxy_protocol_addr`
- `set_real_ip_from` is only a simple filtering control solution which aims to replace automatically `$remote_addr` and `$remote_port` out of the box based on `real_ip_header` directive.
- Upstream advises to use `set_real_ip_from` **OR** `proxy_set_header X-Real-IP ...`, etc. But upstream is a bit confusing in how they advise to do it.

In your scenario, I indeed can control `X-Real-IP` and `X-Forwarded-For` even under `set_real_ip_from` which is not here to prevent that.

My patch BTW under no proxy protocol does:
`            ngx_http_set_ctx(r, NULL, ngx_http_realip_module);`

which clears all the variables sets by NGINX and fallback to the usual ones.

Under proxy protocol, you have something called `    if (ngx_http_get_forwarded_addr(r, &addr, xfwd, value, rlcf->from,
                                    rlcf->recursive)
        != NGX_DECLINED)` which will be in charge of figuring out if that original IP was allowed to provide for a client IP with respect to `real_ip_recursive on/off` too.

So I think it's fine, except we need to improve the documentation on how to do all of this securely and why this is also important to firewall your flows to the PROXY-enabled listener if you are worried. :)
