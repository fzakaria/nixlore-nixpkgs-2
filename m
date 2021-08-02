From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 20:36:13 +0000
Message-ID: <132407.rc681254365@nixpkgs.nixlore.dev>
In-Reply-To: <132407.patch.05d2e7954597@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev> <132407.patch.05d2e7954597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407#discussion_r681254365
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,46 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.autosuspend;
> +  settingsFormat = pkgs.formats.ini {};
> +in {
> +  options.services.autosuspend = {
> +    enable = mkEnableOption "If enabled, NixOS will start the autosuspend service.";

```suggestion
    enable = mkEnableOption "the autosuspend service";
```

This function adds a period to the end and sets up a nice prefix.
