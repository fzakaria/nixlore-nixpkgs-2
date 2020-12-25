From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpd: support passwords in separate files
Date: Fri, 25 Dec 2020 16:14:17 +0000
Message-ID: <107508.rc548889067@nixpkgs.nixlore.dev>
In-Reply-To: <107508.rc548331944@nixpkgs.nixlore.dev>
References: <107508@nixpkgs.nixlore.dev> <107508.rc548331944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107508#discussion_r548889067
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -152,6 +162,37 @@ in {
> [...]
> +        default = [];
> +        example = [
> +          {passwordFile = "/var/lib/secrets/mpd_readonly_password"; permissions = [ "read" ];}
> +          {passwordFile = "/var/lib/secrets/mpd_admin_password"; permissions = ["read" "add" "control" "admin"];}
> +        ];
> +      };
> +
>        credentialsFile = mkOption {

There's this for instance:

https://github.com/NixOS/nixpkgs/blob/57e9cb9112297a0a9ebaf7521f76371ab5971e54/nixos/modules/services/network-filesystems/samba.nix#L64-L72

And:

https://github.com/NixOS/nixpkgs/blob/57e9cb9112297a0a9ebaf7521f76371ab5971e54/lib/modules.nix#L786-L804
