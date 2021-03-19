From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grakn: init at 2.0.0-alpha-9
Date: Fri, 19 Mar 2021 09:34:40 +0000
Message-ID: <116392.rc597528838@nixpkgs.nixlore.dev>
In-Reply-To: <116392.rc594552581@nixpkgs.nixlore.dev>
References: <116392@nixpkgs.nixlore.dev> <116392.rc594552581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116392#discussion_r597528838
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  buildPhase = ''
> +    graknFile=./${graknDir}/grakn
> +    # replace the paths of the grakn boot script with the nix paths
> +    sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" ${graknDir}/grakn
> +    sed -i "85s#java#${openjdk}/bin/java#" ${graknDir}/grakn
> +    sed -i "54s#java#${openjdk}/bin/java#" ${graknDir}/grakn
> +    sed -i "79s#java#${openjdk}/bin/java#" ${graknDir}/grakn

@SuperSandro2000 i changed the sed replacements to awk now, letting the build fail when the replacements could not be done.
