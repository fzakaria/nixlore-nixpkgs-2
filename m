From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Mon, 09 Jan 2023 00:10:50 +0000
Message-ID: <209192.rc1064225392@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042663@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064225392
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +        Documentation="man:cockpit-ws(8)";
> +        Wants="cockpit-motd.service";
> +      };
> +      socketConfig = {
> +        ListenStream=cfg.port;
> +        ExecStartPost= [
> +          "-${cfg.package}/share/cockpit/motd/update-motd \"\" localhost"
> +          "-${pkgs.coreutils}/bin/ln -snf active.motd /run/cockpit/motd"

BTW the initial state is created by using tmpfiles
