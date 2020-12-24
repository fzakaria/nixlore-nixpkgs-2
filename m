From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpd: support passwords in separate files
Date: Thu, 24 Dec 2020 00:36:38 +0000
Message-ID: <107508.rc548331944@nixpkgs.nixlore.dev>
In-Reply-To: <107508.patch.dcbfdf1a71de@nixpkgs.nixlore.dev>
References: <107508@nixpkgs.nixlore.dev> <107508.patch.dcbfdf1a71de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107508#discussion_r548331944
X-GitHub-Login: Sohalt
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

It would probably make sense to remove this option in favor of the newly introduced option or at least add a deprecation notice.
