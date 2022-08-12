From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Fri, 12 Aug 2022 00:15:12 +0000
Message-ID: <185738.rc944029110@nixpkgs.nixlore.dev>
In-Reply-To: <185738.rc941783700@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.rc941783700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r944029110
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +        WorkingDirectory = cfg.dataDir;
> +        StateDirectory = lib.mkIf
> +          (cfg.dataDir == "/var/lib/writefreely")
> +          "writefreely";
> +        ReadOnlyPaths = [cfg.package];
> +        ReadWritePaths = [cfg.dataDir];
> +        LimitNOFILE = "1048576";

Same thing as https://search.nixos.org/options?channel=22.05&show=services.solanum.openFilesLimit&from=0&size=50&sort=relevance&type=packages&query=solanum
