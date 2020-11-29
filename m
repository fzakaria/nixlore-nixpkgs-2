From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sun, 29 Nov 2020 15:04:29 +0000
Message-ID: <98234.rc532221999@nixpkgs.nixlore.dev>
In-Reply-To: <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532221999
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cfg = config.services.n8n;
> +  format = pkgs.formats.json {};
> +  configFile = format.generate "n8n.json" cfg.settings;
> +in
> +{
> +  options.services.n8n = {
> +
> +    enable = mkEnableOption "n8n server.";

```suggestion
    enable = mkEnableOption "n8n server";
```

Period becomes redundant with `mkEnableOption`.
