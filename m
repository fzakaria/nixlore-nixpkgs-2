From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Sun, 15 Oct 2023 08:41:54 +0000
Message-ID: <244941.rc1359834330@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1359834330
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1028,45 +227,91 @@ in
> [...]
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          # Required for connecting to database sockets,
> +          # and listening to unix socket at `cfg.settings.path`
> +          "AF_UNIX"
> +        ];

Could also add
```
SocketBindAllow = cfg.port;
SocketBindDeny = "any";
```
to only allow the service to bind to the declared port.

In principle you could also add
```
IPAccounting = true;
IPAddressAllow = cfg.host;
IPAddressDeny = "any";
```
to only allow the service to bind to the declared host, but then `cfg.host` has to be an IP address (not a name like `localhost`) and this limits both ingress and egress, so if the service has to connect to anything else on the network, this might be too restrictive.
