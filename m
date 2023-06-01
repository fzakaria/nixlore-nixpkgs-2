From: "mmusnjak" <mmusnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Thu, 01 Jun 2023 14:05:34 +0000
Message-ID: <234987.rc1213213131@nixpkgs.nixlore.dev>
In-Reply-To: <234987.rc1213197090@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev> <234987.rc1213197090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#discussion_r1213213131
X-GitHub-Login: mmusnjak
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

If i understood the purpose of finalAtts, we're leaving the version as overridable by the user - but someone just sending in version=1.6.1 will result in a download with a different hash. Or did I misunderstand the purpose of finalAttrs?
