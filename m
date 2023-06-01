From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Thu, 01 Jun 2023 13:56:26 +0000
Message-ID: <234987.rc1213198646@nixpkgs.nixlore.dev>
In-Reply-To: <234987.patch.aafe0f4314ae@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev> <234987.patch.aafe0f4314ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#discussion_r1213198646
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "apache";
> +    repo   = "datasketches-postgresql";
> +    rev    = "refs/tags/${finalAttrs.version}";
> +    sha256 = finalAttrs.hash;
> +  };
> +
> +  cpp_library = (cpp_sources { version = finalAttrs.cpp_version; hash = finalAttrs.cpp_hash; });

1. There's no need to create the attributes `cpp_version` and `cpp_hash`, use their value directly inside here.
