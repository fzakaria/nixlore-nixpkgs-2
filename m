From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zq: init at v1.2.0
Date: Sat, 13 Aug 2022 14:56:07 +0000
Message-ID: <170764.rc945157111@nixpkgs.nixlore.dev>
In-Reply-To: <170764.patch.8a7327191144@nixpkgs.nixlore.dev>
References: <170764@nixpkgs.nixlore.dev> <170764.patch.8a7327191144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170764#discussion_r945157111
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zq/default.nix b/pkgs/development/tools/zq/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  subPackages = [ "cmd/zq" ];
> +
> +  ldflags = [ "-s" "-X" "github.com/brimdata/zed/cli.Version=${version}" ];
> +
> +  passthru.tests = testers.testVersion { package = zq; };
> +
> +  meta = with lib; {
> +    description = "zq is a lot like jq but is built from the ground up as a search and analytics engine based on the Zed data model. Since Zed data is a proper superset of JSON, zq also works natively with JSON.";

The description is too long, and should not end with a period.
