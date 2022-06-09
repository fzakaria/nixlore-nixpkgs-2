From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra-cpp-driver: init at 2.16.2
Date: Thu, 09 Jun 2022 20:16:45 +0000
Message-ID: <176535.rc893917300@nixpkgs.nixlore.dev>
In-Reply-To: <176535.patch.ac769bb15800@nixpkgs.nixlore.dev>
References: <176535@nixpkgs.nixlore.dev> <176535.patch.ac769bb15800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176535#discussion_r893917300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cassandra-cpp-driver/default.nix b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    LIBUV_ROOT_DIR = "${libuv}/";
> +    nativeBuildInputs = [ cmake ];
> +    buildInputs = [ zlib libuv openssl.dev ];
> +
> +    cmakeFlags = lib.attrsets.mapAttrsToList
> +      (name: value: "-DCASS_BUILD_${name}:BOOL=${if value then "ON" else "OFF"}") {
> +        EXAMPLES = examples;
> +      };

This is a bit over engineered to set one value.
