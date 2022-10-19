From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Apache Kafka upgrade to 3.x
Date: Wed, 19 Oct 2022 07:26:36 +0000
Message-ID: <185169.rc999039136@nixpkgs.nixlore.dev>
In-Reply-To: <185169.rc950371307@nixpkgs.nixlore.dev>
References: <185169@nixpkgs.nixlore.dev> <185169.rc950371307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185169#discussion_r999039136
X-GitHub-Login: srhb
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

I agree with this reasoning. We could do with a better sunset policy (I've been very inconsistent, personally) such that every release keeps at least the _newest_ release from the prior NixOS version (though it's not strictly necessary due to leniency in kafka upgrades) but it really should be pinned even within a single kafka version. Thanks!
