From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Thu, 04 Nov 2021 15:37:44 +0000
Message-ID: <141650.rc742959178@nixpkgs.nixlore.dev>
In-Reply-To: <141650.patch.0a6d22c6c3f5@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.patch.0a6d22c6c3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r742959178
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +        hostnames = convertListArgs "--hostname" cfg.hostnames;
> +      in
> +      {
> +        description = "Agate";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +        preStart = ''
> +          if [ ! -d '${cfg.contentDir}' ]; then

```suggestion
          if [ ! -d ${escapeShellArg cfg.contentDir} ]; then
```
also for all other occurences of straight interpolation.

both this and the following creation would be better expressed as `systemd.tmpfiles` rules as well, as it stands the script would be executed with user permissions and probably won't work reliably
