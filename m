From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sun, 15 Aug 2021 03:33:26 +0000
Message-ID: <130857.rc689023107@nixpkgs.nixlore.dev>
In-Reply-To: <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev> <130857.patch.13522b74b200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#discussion_r689023107
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20003,7 +20003,7 @@ in
>    check_systemd = callPackage ../servers/monitoring/nagios/plugins/check_systemd.nix { };
>  
>    neo4j = callPackage ../servers/nosql/neo4j {
> -    jre = jre8_headless;
> +    jre = openjdk11;

I'm not exactly sure if neo4j runs properly with headless or not.
If it can, using openjdk11_headless would reduce the size of the resulting closure.
If we are not sure, I would prefer to test with openjdk11_headless
