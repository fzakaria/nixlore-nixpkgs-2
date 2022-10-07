From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Fri, 07 Oct 2022 12:10:37 +0000
Message-ID: <192649.rc990018709@nixpkgs.nixlore.dev>
In-Reply-To: <192649.rc989994452@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev> <192649.rc989994452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r990018709
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/janusgraph/default.nix b/pkgs/servers/janusgraph/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    # Add the jars in $JANUSGRAPH_HOME/lib that start with "janusgraph"
> +    CP="$CP":$(find -L $JANUSGRAPH_LIB -name 'janusgraph*.jar' | sort | tr '\n' ':')
> +    # Add the remaining jars in $JANUSGRAPH_HOME/lib.
> +    CP="$CP":$(find -L $JANUSGRAPH_LIB -name '*.jar' \
> +                    \! -name 'janusgraph*' \
> +                    \! -name 'slf4j-log4j12*.jar' | sort | tr '\n' ':')
> +
> +    makeWrapper ${adoptopenjdk-jre-openj9-bin-11}/bin/java $out/bin/janusgraph-server \

I've simplified it to `jdk11`. Not sure if the chain can go any higher.
