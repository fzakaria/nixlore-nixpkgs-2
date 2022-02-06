From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove some dead packages
Date: Sun, 06 Feb 2022 23:10:52 +0000
Message-ID: <158412.rc800246541@nixpkgs.nixlore.dev>
In-Reply-To: <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
References: <158412@nixpkgs.nixlore.dev> <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158412#discussion_r800246541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -408,6 +415,7 @@ mapAliases ({
>    icedtea8_web = adoptopenjdk-icedtea-web; # added 2019-08-21
>    icedtea_web = adoptopenjdk-icedtea-web; # added 2019-08-21
>    idea = jetbrains; # added 2017-04-03
> +  idrisPackages.protobuf = throw "idrisPackages.protobuf has been removed: abandoned by upstream"; # added 2022-02-06

This wont work and overrides idrisPackages to only contain protobuf. This need to be moved to where idrisPackages is declared.

```suggestion
  idrisPackages.protobuf = throw "idrisPackages.protobuf has been removed because abandoned by upstream"; # added 2022-02-06
```
