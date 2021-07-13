From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix neo4j java home
Date: Tue, 13 Jul 2021 20:52:03 +0000
Message-ID: <130114.rc669101887@nixpkgs.nixlore.dev>
In-Reply-To: <130114.patch.2ed8c5f4a901@nixpkgs.nixlore.dev>
References: <130114@nixpkgs.nixlore.dev> <130114.patch.2ed8c5f4a901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130114#discussion_r669101887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19911,7 +19911,7 @@ in
>  
>    check_systemd = callPackage ../servers/monitoring/nagios/plugins/check_systemd.nix { };
>  
> -  neo4j = callPackage ../servers/nosql/neo4j { };
> +  neo4j = callPackage ../servers/nosql/neo4j { jre = jre8_headless; };

```suggestion
  neo4j = callPackage ../servers/nosql/neo4j {
    jre = jre8_headless;
  };
```
