From: "noctarius" <noctarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed TimescaleDB License Information
Date: Tue, 07 Mar 2023 05:50:07 +0000
Message-ID: <219826.rc1127370504@nixpkgs.nixlore.dev>
In-Reply-To: <219826.rc1127304944@nixpkgs.nixlore.dev>
References: <219826@nixpkgs.nixlore.dev> <219826.rc1127304944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219826#discussion_r1127370504
X-GitHub-Login: noctarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb-apache.nix b/pkgs/servers/sql/postgresql/ext/timescaledb-apache.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "timescale";
> +    repo = "timescaledb";
> +    rev = version;
> +    sha256 = "sha256-3Pne4L9P8mJv2ja6EpxtpCBCYvlCP6D5CzDtkkvE23c=";
> +  };
> +
> +  cmakeFlags = [ "-DSEND_TELEMETRY_DEFAULT=OFF" "-DREGRESS_CHECKS=OFF" "-DTAP_CHECKS=OFF" "-DAPACHE_ONLY=ON" ]

Thanks @IndeedNotJames for the suggestions. I have to admit that I don't know anything about nix. I just found it when a community member asked about the nix packages. I'd also argue if TSL is unfree, but that depends on the definition. I guess the licenses for Cassandra or Mongo, but I see those are also marked as unfree though.

For the suggested change, I think the row to define the package name is wrong, or do I misread how this works? I would expect it to add "-apache" when unfree is enabled. At least that's how it reads 😅
