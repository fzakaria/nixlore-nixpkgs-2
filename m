From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grakn: init at 2.0.0-alpha-9
Date: Mon, 15 Mar 2021 17:45:08 +0000
Message-ID: <116392.rc594552581@nixpkgs.nixlore.dev>
In-Reply-To: <116392.patch.305414489278@nixpkgs.nixlore.dev>
References: <116392@nixpkgs.nixlore.dev> <116392.patch.305414489278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116392#discussion_r594552581
X-GitHub-Login: SuperSandro2000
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

Can we just replace all java with the nix path?
