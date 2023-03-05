From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Sun, 05 Mar 2023 17:21:06 +0000
Message-ID: <213510.rc1125703463@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1090700799@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1090700799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1125703463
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

So… I dropped the patch as it is working without it :). I misunderstood everything about how NGINX worked **and** I was not able to reproduce my initial issues without the patch.

I tried to cook up some attack tests but `curl` is not really good for this usecase, I reached the author to ask if he was okay with more flexibility on this which would open up to attack testing, but this is not ready for now.

I put it as a FIXME and will revisit it in the next months, in the meantime, I will just do basic sanity checks by hand on deployed servers.
