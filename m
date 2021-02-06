From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vsftpd: add userlist type
Date: Sat, 06 Feb 2021 07:07:14 +0000
Message-ID: <111441.rc571375968@nixpkgs.nixlore.dev>
In-Reply-To: <111441.patch.74e1ba300468@nixpkgs.nixlore.dev>
References: <111441@nixpkgs.nixlore.dev> <111441.patch.74e1ba300468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111441#discussion_r571375968
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
> @@ -300,10 +304,13 @@ in
> [...]
>      users.groups.ftp.gid = config.ids.gids.ftp;
>  
> +
>      # If you really have to access root via FTP use mkOverride or userlistDeny
>      # = false and whitelist root
>      services.vsftpd.userlist = if cfg.userlistDeny then ["root"] else [];
>  
> +    services.vsftpd.userlistFile = lib.mkIf (cfg.userlist != []) (pkgs.writeText "userlist" (concatMapStrings (x: "${x}\n") cfg.userlist));

Should these be combined?

```
services.vsftpd = {
  userlist = ...;
  userlistFile = ...;
};
