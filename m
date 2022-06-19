From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tempo: 1.1.0 -> 1.4.1, add NixOS module
Date: Sun, 19 Jun 2022 14:23:35 +0000
Message-ID: <178249.rc901114514@nixpkgs.nixlore.dev>
In-Reply-To: <178249.patch.80ca4578ad6a@nixpkgs.nixlore.dev>
References: <178249@nixpkgs.nixlore.dev> <178249.patch.80ca4578ad6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178249#discussion_r901114514
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  settingsFormat = pkgs.formats.yaml {};
> +in {
> +  options.services.tempo = {
> +    enable = mkEnableOption "Grafana Tempo";
> +
> +    configuration = mkOption {
> +      type = (pkgs.formats.json {}).type;

```suggestion
      type = settingsFormat.type;
```
