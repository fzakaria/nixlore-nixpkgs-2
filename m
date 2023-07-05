From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slskd: init module
Date: Wed, 05 Jul 2023 22:29:18 +0000
Message-ID: <233648.rc1253718300@nixpkgs.nixlore.dev>
In-Reply-To: <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
References: <233648@nixpkgs.nixlore.dev> <233648.patch.4240e77d5290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233648#discussion_r1253718300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -0,0 +1,201 @@
> [...]
> +  settingsFormat = pkgs.formats.yaml {};
> +in {
> +  options.services.slskd = with lib; with types; {
> +    enable = mkEnableOption "enable slskd";
> +
> +    rotateLogs = mkEnableOption "enable an unit and timer that will rotate logs in /var/slskd/logs";
> +
> +    package = mkPackageOptionMD pkgs "slskd";

```suggestion
    package = mkPackageOptionMD pkgs "slskd" { };
```
