From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Fri, 15 Apr 2022 16:58:13 +0000
Message-ID: <166135.rc851378361@nixpkgs.nixlore.dev>
In-Reply-To: <166135.rc851304915@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.rc851304915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851378361
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21375,7 +21375,11 @@ with pkgs;
>  
>    hasura-cli = callPackage ../servers/hasura/cli.nix { };
>  
> -  hbase = callPackage ../servers/hbase {};
> +  inherit (callPackage ../servers/hbase {}) hbase_1_7_1 hbase_2_4_11 hbase_3_0_0_a2;
> +  hbase1 = hbase_1_7_1;

> Then why the full version with a another number after patch is exposed?

We could drop the maintenance version number from the name and just have major/minor

> PS: python2 got removed

doesn't look like it
```
[illustris@illustris-thinkpad:~]$ nix run github:nixos/nixpkgs/master#python2 -- --version
Python 2.7.18
[illustris@illustris-thinkpad:~]$ nix run github:nixos/nixpkgs/master#python27 -- --version
Python 2.7.18
```

> alias

I guess the major versions could be made into aliases, but that would go against your original point about having to update more things. Version changes would need both aliases and all_packages to be updated.
