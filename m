From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge-1_x: Remove older version of Deluge
Date: Tue, 17 Aug 2021 14:40:18 +0000
Message-ID: <134448.rc690438335@nixpkgs.nixlore.dev>
In-Reply-To: <134448.patch.780135ad5ce5@nixpkgs.nixlore.dev>
References: <134448@nixpkgs.nixlore.dev> <134448.patch.780135ad5ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134448#discussion_r690438335
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -180,12 +180,13 @@ in {
> [...]
> -      if versionAtLeast config.system.stateVersion "20.09" then
> -        pkgs.deluge-2_x
> -      else
> -        pkgs.deluge-1_x
> -    );
> +    assertions = [
> +      { assertion = versionAtLeast config.system.stateVersion "20.09";
> +        message = "stateVersion of 20.09 or greater required for deluge-2_x";

I think this message might mislead people into changing their stateVersion (which they should not do!). This assertion should be removed and instead a line added to `pkgs/top-level/aliases.nix` which will show an error like `Deluge 1.x is no longer supported, please set services.deluge.package = pkgs.deluge-2_x;` when someone is trying to use deluge-1_x.
