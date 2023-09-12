From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Tue, 12 Sep 2023 14:54:05 +0000
Message-ID: <253995.rc1323170822@nixpkgs.nixlore.dev>
In-Reply-To: <253995.patch.f5a6aa1a1f47@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.patch.f5a6aa1a1f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1323170822
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -0,0 +1,93 @@
> [...]
> +  configFile = settingsFormat.generate "frp.ini" cfg.settings;
> +  isClient = (cfg.role == "client");
> +  isServer = (cfg.role == "server");
> +in
> +{
> +  options = {
> +    services.frp = {
> +      enable = mkEnableOption (lib.mdDoc "Whether to enable Frp.");

```suggestion
      enable = mkEnableOption (lib.mdDoc "frp.");
```
