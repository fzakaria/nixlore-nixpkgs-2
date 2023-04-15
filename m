From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: init module
Date: Sat, 15 Apr 2023 13:55:38 +0000
Message-ID: <223730.rc1167549523@nixpkgs.nixlore.dev>
In-Reply-To: <223730.patch.907bd4927b7f@nixpkgs.nixlore.dev>
References: <223730@nixpkgs.nixlore.dev> <223730.patch.907bd4927b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223730#discussion_r1167549523
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -0,0 +1,41 @@
> [...]
> +  config =
> +    let
> +      cfg = config.programs.clash-verge;
> +    in
> +    lib.mkIf cfg.enable {
> +
> +      environment.systemPackages = [
> +        pkgs.clash-verge

As the wrapper always shadows the unwrapped binary, this is redundant and can be removed (when tun mode is enabled).
