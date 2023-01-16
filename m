From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wiki-js: Add git and openssh to the wiki-js service path to enable git backups.
Date: Mon, 16 Jan 2023 23:23:52 +0000
Message-ID: <207748.rc1071627002@nixpkgs.nixlore.dev>
In-Reply-To: <207748.patch.eef1f7091900@nixpkgs.nixlore.dev>
References: <207748@nixpkgs.nixlore.dev> <207748.patch.eef1f7091900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207748#discussion_r1071627002
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
> @@ -113,7 +113,14 @@ in {
>        documentation = [ "https://docs.requarks.io/" ];
>        wantedBy = [ "multi-user.target" ];
>  
> -      path = with pkgs; [ coreutils ];
> +      path = with pkgs; [
> +        coreutils

Isn't `coreutils` already in the default path for systemd services?

Regardless, this change looks reasonable enough to me
