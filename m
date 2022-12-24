From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weaviate: init at 1.17.0
Date: Sat, 24 Dec 2022 14:24:59 +0000
Message-ID: <207462.rc1056828534@nixpkgs.nixlore.dev>
In-Reply-To: <207462.patch.60739eb82f03@nixpkgs.nixlore.dev>
References: <207462@nixpkgs.nixlore.dev> <207462.patch.60739eb82f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207462#discussion_r1056828534
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/weaviate/default.nix b/pkgs/servers/search/weaviate/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-WkuD9DQFTslTbjjSaS9iLPm79Aay8g7pP/KEBWwo/Z4=";
> +
> +  subPackages = [ "cmd/weaviate-server" ];
> +
> +  postInstall = ''
> +    mv $out/bin/weaviate-server $out/bin/weaviate

Use `ln -s` instead of `mv`.
