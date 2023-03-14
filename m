From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet: build01494 -> 01497
Date: Tue, 14 Mar 2023 00:30:57 +0000
Message-ID: <207883.rc1134747766@nixpkgs.nixlore.dev>
In-Reply-To: <207883.patch.68cb767b94f7@nixpkgs.nixlore.dev>
References: <207883@nixpkgs.nixlore.dev> <207883.patch.68cb767b94f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207883#discussion_r1134747766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/freenet/freenetWrapper b/pkgs/applications/networking/p2p/freenet/freenetWrapper
> @@ -1,7 +1,9 @@
>  #! @bash@/bin/bash
>  set -eo pipefail
>  PATH=@coreutils@/bin:$PATH
> -export CLASSPATH=@freenet@/share/freenet/bcprov.jar:@freenet@/share/freenet/freenet-ext.jar:@freenet@/share/freenet/jna_platform.jar:@freenet@/share/freenet/jna.jar:@freenet@/share/freenet/freenet.jar
> +export CLASSPATH=$(find @outFreenet@/deps/ -name "*.jar"|grep -v bcprov-jdk15on-1.48.jar|tr $'\n' :)
> +CLASSPATH=$CLASSPATH:@outFreenet@/share/freenet/freenet-ext.jar
> +CLASSPATH=$CLASSPATH:@outFreenet@/share/freenet/freenet.jar

```suggestion
CLASSPATH=$CLASSPATH:@outFreenet@/share/freenet/freenet-ext.jar:@outFreenet@/share/freenet/freenet.jar
```
