From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Fri, 14 Oct 2022 19:55:39 +0000
Message-ID: <185169.rc996091430@nixpkgs.nixlore.dev>
In-Reply-To: <185169.rc950371307@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.rc950371307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r996091430
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15296,9 +15296,11 @@ with pkgs;
>    apacheAnt_1_9 = callPackage ../development/tools/build-managers/apache-ant/1.9.nix { };
>    ant = apacheAnt;
>  
> -  apacheKafka = apacheKafka_2_8;
> -  apacheKafka_2_7 = callPackage ../servers/apache-kafka { majorVersion = "2.7"; };
> +  apacheKafka = apacheKafka_3_2;

Personally we lock this to the specific version, as would hope most shops do, since you can't just upgrade this without doing rolling version management and setting a version parameter in the properties. So it shouldn't impact anyone.
