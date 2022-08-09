From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Tue, 09 Aug 2022 19:20:55 +0000
Message-ID: <171878.rc941720633@nixpkgs.nixlore.dev>
In-Reply-To: <171878.patch.1882cdb252c4@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev> <171878.patch.1882cdb252c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#discussion_r941720633
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -282,6 +330,42 @@ in {
> [...]
> +        description = "Seafile WebDAV Extension";
> +        wantedBy = [ "seafile.target" ];
> +        partOf = [ "seafile.target" ];
> +        after = [ "network.target" "seaf-server.service" ];
> +        requires = [ "seaf-server.service" ];
> +        restartTriggers = [ seahubSettings ];
> +        environment = {
> +          PYTHONPATH = "${pkgs.seafdav.pythonPath}:${pkgs.seafdav}:/etc/seafile";

Do we need `/etc/seafile` in pythonpath?
```suggestion
          PYTHONPATH = "${pkgs.seafdav.pythonPath}:${pkgs.seafdav}";
```
