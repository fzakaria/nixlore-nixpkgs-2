From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-kafka: replace ParNew to G1 YoungGeneration
Date: Mon, 12 Oct 2020 20:01:00 +0000
Message-ID: <100115.rc503505736@nixpkgs.nixlore.dev>
In-Reply-To: <100115.patch.6cc8a8e1e613@nixpkgs.nixlore.dev>
References: <100115@nixpkgs.nixlore.dev> <100115.patch.6cc8a8e1e613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100115#discussion_r503505736
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
> @@ -95,10 +95,7 @@ in {
>          "-Xmx1G"
>          "-Xms1G"
>          "-XX:+UseCompressedOops"
> -        "-XX:+UseParNewGC"
> -        "-XX:+UseConcMarkSweepGC"
> -        "-XX:+CMSClassUnloadingEnabled"
> -        "-XX:+CMSScavengeBeforeRemark"
> +        "-XX:+UseG1GC"

I wonder if there's a need to be explicit since G1 should be default GC since java 9.
