From: "DavidRConnell" <DavidRConnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neo4j: resolve compgen dependency error
Date: Sun, 15 Aug 2021 20:31:49 +0000
Message-ID: <130857.rc689139661@nixpkgs.nixlore.dev>
In-Reply-To: <130857.rc689023107@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev> <130857.rc689023107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857#discussion_r689139661
X-GitHub-Login: DavidRConnell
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

I tried running a few things using the headless and it seems to work fine so made the switch.
