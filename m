From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/devpi-server: init
Date: Tue, 06 Jun 2023 08:04:05 +0000
Message-ID: <230696.rc1219135037@nixpkgs.nixlore.dev>
In-Reply-To: <230696.patch.0c26ebe5e204@nixpkgs.nixlore.dev>
References: <230696@nixpkgs.nixlore.dev> <230696.patch.0c26ebe5e204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230696#discussion_r1219135037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/devpi-server.nix b/nixos/modules/services/web-servers/devpi-server.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cfg = config.services.${serviceName};
> +  serverDir = "/var/lib/devpi";
> +in {
> +  options.services.devpi-server = {
> +    enable = mkEnableOption (mdDoc "Devpi Server");
> +
> +    primaryUrl = mkOption {
> +      type = types.str;

```suggestion
      type = types.nullOr types.str;
```
This seems to be optional
