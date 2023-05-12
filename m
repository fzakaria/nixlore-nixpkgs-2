From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Fri, 12 May 2023 09:54:28 +0000
Message-ID: <200756.rc1192164008@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1192164008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/hugegraph/unwrapped.nix b/pkgs/servers/nosql/hugegraph/unwrapped.nix
> @@ -0,0 +1,99 @@
> [...]
> +      sed -i '/tar zxvf /d' hugegraph-dist/pom.xml
> +      cp -r ${fetchFromGitHub {
> +        owner = "swagger-api";
> +        repo = "swagger-ui";
> +        rev = "v4.15.5";
> +        hash = "sha256-cadQhmgOdIGhuH2YCN+6D00KN4vfXrAE1PeyUsC0ppw=";
> +      }} hugegraph-dist/swagger-ui-4.15.5
> +      chmod +w -R hugegraph-dist/swagger-ui-4.15.5

This should be moved into a let in and the version number should come from one variable
