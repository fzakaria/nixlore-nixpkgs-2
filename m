From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Thu, 04 May 2023 01:58:31 +0000
Message-ID: <227765.rc1184471164@nixpkgs.nixlore.dev>
In-Reply-To: <227765.patch.1e39c977f732@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.patch.1e39c977f732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1184471164
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/darling.nix b/nixos/modules/programs/darling.nix
> @@ -0,0 +1,22 @@
> [...]
> +with lib;
> +let
> +  cfg = config.programs.darling;
> +in {
> +  options = {
> +    programs.darling = {
> +      enable = mkEnableOption (lib.mdDoc "Darling, a Darwin/macOS compatibility layer for Linux");
> +      package = mkPackageOptionMD pkgs "darling" {};

```suggestion
      enable = lib.mkEnableOption (lib.mdDoc "Darling, a Darwin/macOS compatibility layer for Linux");
      package = lib.mkPackageOptionMD pkgs "darling" {};
```
