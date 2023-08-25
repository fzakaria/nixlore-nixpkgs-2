From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unpackerr: init
Date: Fri, 25 Aug 2023 08:36:08 +0000
Message-ID: <241605.rc1305368720@nixpkgs.nixlore.dev>
In-Reply-To: <241605.patch.554459899542@nixpkgs.nixlore.dev>
References: <241605@nixpkgs.nixlore.dev> <241605.patch.554459899542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241605#discussion_r1305368720
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.unpackerr = {
> +      description = "Unpackerr";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";

This should already be the default.
https://www.freedesktop.org/software/systemd/man/systemd.service.html#Type=
