From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable VMWare Guest Support for aarch64
Date: Mon, 10 Oct 2022 05:15:31 +0000
Message-ID: <195321.rc990918117@nixpkgs.nixlore.dev>
In-Reply-To: <195321.patch.23e5dd69abe2@nixpkgs.nixlore.dev>
References: <195321@nixpkgs.nixlore.dev> <195321.patch.23e5dd69abe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195321#discussion_r990918117
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -23,7 +23,7 @@ in
>  
>    config = mkIf cfg.enable {
>      assertions = [ {
> -      assertion = pkgs.stdenv.hostPlatform.isx86;
> +      assertion = pkgs.stdenv.hostPlatform.isx86 || pkgs.stdenv.hostPlatform.isAarch64;

via https://github.com/NixOS/nixpkgs/blob/b2190a3cce35008d2573c75b97ccb20a000637b7/lib/systems/inspect.nix#L25
