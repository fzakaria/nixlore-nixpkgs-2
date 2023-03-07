From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed TimescaleDB License Information
Date: Tue, 07 Mar 2023 06:02:22 +0000
Message-ID: <219826.rc1127376668@nixpkgs.nixlore.dev>
In-Reply-To: <219826.rc1127304944@nixpkgs.nixlore.dev>
References: <219826@nixpkgs.nixlore.dev> <219826.rc1127304944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219826#discussion_r1127376668
X-GitHub-Login: emilylange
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

Oops, yes, my bad^^

```
pname = "timescaledb${lib.optionalString enableUnfree "-apache"}";
```
should be flipped to
```
pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
```

Fixed my original comment, thank you :)
