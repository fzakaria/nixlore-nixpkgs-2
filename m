From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: add scim-keycloak-user-storage-spi plugin
Date: Wed, 04 Jan 2023 14:58:36 +0000
Message-ID: <207953.rc1061570634@nixpkgs.nixlore.dev>
In-Reply-To: <207953.patch.0874afef464c@nixpkgs.nixlore.dev>
References: <207953@nixpkgs.nixlore.dev> <207953.patch.0874afef464c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207953#discussion_r1061570634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix b/pkgs/servers/keycloak/scim-keycloak-user-storage-spi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    maven
> +  ];
> +
> +  installPhase = ''
> +    JAR=$(find target -iname "*.jar")
> +    install -D "$JAR" "$out/$(basename $JAR)"

The jar file probably has a stable location. Please use that instead.
