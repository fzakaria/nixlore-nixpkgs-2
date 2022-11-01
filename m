From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use acme locations only on port 80
Date: Tue, 01 Nov 2022 23:29:21 +0000
Message-ID: <199033.rc1010993311@nixpkgs.nixlore.dev>
In-Reply-To: <199033.patch.8ac815522cae@nixpkgs.nixlore.dev>
References: <199033@nixpkgs.nixlore.dev> <199033.patch.8ac815522cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199033#discussion_r1010993311
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -307,7 +307,6 @@ let
>          server {
>            ${concatMapStringsSep "\n" listenString hostListen}
>            server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
> -          ${acmeLocation}
>            ${optionalString (vhost.root != null) "root ${vhost.root};"}

```suggestion
          ${optionalString (!vhost.forceSSL) acmeLocation}
          ${optionalString (vhost.root != null) "root ${vhost.root};"}
```
