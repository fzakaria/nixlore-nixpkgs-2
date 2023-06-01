From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Thu, 01 Jun 2023 13:55:21 +0000
Message-ID: <234987.rc1213197090@nixpkgs.nixlore.dev>
In-Reply-To: <234987.patch.aafe0f4314ae@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev> <234987.patch.aafe0f4314ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#discussion_r1213197090
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cpp_version = "4.1.0";
> +  cpp_hash = "sha256-vPoFzRxOXlEAiiHH9M5S6255ahzaKsGNYS0cdHwrRYw=";
> +
> +  src = fetchFromGitHub {
> +    owner  = "apache";
> +    repo   = "datasketches-postgresql";
> +    rev    = "refs/tags/${finalAttrs.version}";
> +    sha256 = finalAttrs.hash;

1. There's no need to create an attribute for this, please add the hash as a string inside `fetchFromGitHub`.
2. The attribute `sha256` should be renamed into `hash`.
