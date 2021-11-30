From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Tue, 30 Nov 2021 04:08:33 +0000
Message-ID: <147973.rc758916009@nixpkgs.nixlore.dev>
In-Reply-To: <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r758916009
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/vhost-options.nix b/nixos/modules/services/web-servers/caddy/vhost-options.nix
> @@ -1,28 +1,77 @@
> [...]
> +
> +    logFormat = mkOption {
> +      type = types.lines;
> +      default = ''
> +        output file ${cfg.logDir}/access-${config.hostName}.log
> +      '';
> +      defaultText = ''
> +        output file /var/log/caddy/access-''${hostName}.log

```suggestion
        output file ''${config.services.caddy.logDir}/access-''${hostName}.log
```
or similar
