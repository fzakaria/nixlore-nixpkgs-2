From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grakn: init at version 1.8.4
Date: Sun, 14 Mar 2021 18:16:03 +0000
Message-ID: <116334.rc593939956@nixpkgs.nixlore.dev>
In-Reply-To: <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev> <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334#discussion_r593939956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
> @@ -0,0 +1,85 @@
> [...]
> +    buildPhase = ''
> +        graknFile=./${graknDir}/grakn
> +
> +        # replace the paths of the grakn boot script with the nix paths
> +        sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" $graknFile
> +        sed -i "85s#java#${openjdk}/bin/java#" $graknFile
> +        sed -i "54s#java#${openjdk}/bin/java#" $graknFile
> +        sed -i "79s#java#${openjdk}/bin/java#" $graknFile

```suggestion
        sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" ${graknDir}/grakn
        sed -i "85s#java#${openjdk}/bin/java#" ${graknDir}/grakn
        sed -i "54s#java#${openjdk}/bin/java#" ${graknDir}/grakn
        sed -i "79s#java#${openjdk}/bin/java#" ${graknDir}/grakn
```
