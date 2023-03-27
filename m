From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Mon, 27 Mar 2023 19:41:00 +0000
Message-ID: <207248.rc1149715973@nixpkgs.nixlore.dev>
In-Reply-To: <207248.rc1149707374@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev> <207248.rc1149707374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#discussion_r1149715973
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -311,9 +311,9 @@ let
> [...]
> -          # UDP listener for **QUIC+HTTP/3
> -          listen ${addr}:${toString port} http3 "
> +          # UDP listener for QUIC transport protocol.
> +          (if ssl && vhost.quic then "
> +          listen ${addr}:${toString port} quic "
>            + optionalString vhost.default "default_server "
>            + optionalString vhost.reuseport "reuseport "
>            + optionalString (extraParameters != []) (concatStringsSep " " extraParameters)

So, taking the commit in hg, I see:
```
Now "ssl", "proxy_protocol" and "http2" are not allowed with "quic" in "listen"
directive.  Previously, only "ssl" was not allowed.
```

So, you could go like this:

```
let incompatibleParameters = [ "ssl" "proxy_protocol" "http2" ];
     isCompatibleParameter = param: !(any (p: p == param) incompatibleParameters);
in filter isCompatibleParameter extraParameters
```

(I let you adapt it to the exact code.)

Therefore, it's impossible to get a broken configuration especially if we generate the listen string ourselves.

Also, we probably want to have assertions errors for cases where the user explicitly set a "proxy_protocol"-only listener or "http2"-only listener, but that's probably out of scope for this PR as it needs to move those parameters in the signature and remove them from `extraParameters`.
