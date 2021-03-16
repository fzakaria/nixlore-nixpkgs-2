From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grakn: init at 2.0.0-alpha-9
Date: Tue, 16 Mar 2021 06:57:48 +0000
Message-ID: <116392.rc594903797@nixpkgs.nixlore.dev>
In-Reply-To: <116392.rc594552581@nixpkgs.nixlore.dev>
References: <116392@nixpkgs.nixlore.dev> <116392.rc594552581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116392#discussion_r594903797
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

not really, the word java is in the original script way more often, sometimes in method names, sometimes in strings or variable names;
I thought about that because it would have been easier but from my POV I had to go with this approach to not break anything
