From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-kafka: replace ParNew to G1 YoungGeneration
Date: Mon, 12 Oct 2020 21:23:05 +0000
Message-ID: <100115.rc503538720@nixpkgs.nixlore.dev>
In-Reply-To: <100115.rc503505736@nixpkgs.nixlore.dev>
References: <100115@nixpkgs.nixlore.dev> <100115.rc503505736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100115#discussion_r503538720
X-GitHub-Login: GTrunSec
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

https://github.com/apache/kafka/blob/aba9036eb681597911343510e246de4fc547a479/bin/kafka-run-class.sh#L257. I think, the option of default should be matched with this line of the shell. otherwise, I can remove the default flags to list of example such as `XX:+DisableExplicitGC was replaced by -XX:+ExplicitGCInvokesConcurrent in the default JVM settings.  ` may this will be a good way to comment for users.  it does not matter the flag is default setting or not.  Or set the default list to empty(the example list as explain option).
