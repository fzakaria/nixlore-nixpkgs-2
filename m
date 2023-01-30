From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Mon, 30 Jan 2023 14:31:09 +0000
Message-ID: <213510.rc1090700799@nixpkgs.nixlore.dev>
In-Reply-To: <213510@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1090700799
X-GitHub-Login: SuperSandro2000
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

I didn't think this through yet but how dangerous would this be with the following headers recommended by upstreams doc?

```nginx
set_real_ip_from ${somePrivateIpv4};
set_real_ip_from ${somePrivateIpv6};

real_ip_header proxy_protocol;

proxy_set_header X-Real-IP       $proxy_protocol_addr;
proxy_set_header X-Forwarded-For $proxy_protocol_addr;
```
