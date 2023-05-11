From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/syncplay: add saltFile and extraArgs option
Date: Thu, 11 May 2023 12:35:51 +0000
Message-ID: <220096.rc1191112808@nixpkgs.nixlore.dev>
In-Reply-To: <220096.rc1190204195@nixpkgs.nixlore.dev>
References: <220096@nixpkgs.nixlore.dev> <220096.rc1190204195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220096#discussion_r1191112808
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -74,6 +98,13 @@ in
> [...]
> 
>    config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = cfg.salt == null || cfg.saltFile == null;
> +          message = ''
> +            <option>services.syncplay.salt</option> and <option>services.syncplay.saltFile</option> are mutually exclusive.
> +          '';
> +      }

manually squashed into the right commit
