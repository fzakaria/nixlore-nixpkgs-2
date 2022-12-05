From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Mon, 05 Dec 2022 22:52:03 +0000
Message-ID: <200756.rc1040185760@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655121@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1040185760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/wrapper.nix b/pkgs/servers/nosql/janusgraph/wrapper.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    mkdir -p $out/bin $out/share/janusgraph
> +    cp -r $src/conf $src/scripts $src/lib $out/share/janusgraph
> +
> +    JANUSGRAPH_LIB=$out/share/janusgraph/lib
> +    classpath=""
> +    # Add the slf4j-log4j12 binding
> +    classpath="$classpath":$(find -L $JANUSGRAPH_LIB -name 'slf4j-log4j12*.jar' | sort | tr '\n' ':')

Then please comment this accordingly
