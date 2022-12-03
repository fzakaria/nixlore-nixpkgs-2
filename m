From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Sat, 03 Dec 2022 01:13:52 +0000
Message-ID: <200756.rc1038656463@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1038656463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/hugegraph/default.nix b/pkgs/servers/nosql/hugegraph/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +    LIB=$out/share/${pname}/lib
> +    # Add the slf4j-log4j12 binding
> +    CP=$(find -L $LIB -name 'log4j-slf4j-impl*.jar' | sort | tr '\n' ':')
> +    # Add the jars in lib that start with "hugegraph"
> +    CP="$CP":$(find -L $LIB -name 'hugegraph*.jar' | sort | tr '\n' ':')
> +    # Add the remaining jars in lib.
> +    CP="$CP":$(find -L $LIB -name '*.jar' \

```suggestion
    CP+=":$(find -L $LIB -name 'hugegraph*.jar' | sort | tr '\n' ':')"
    # Add the remaining jars in lib.
    CP+=":$(find -L $LIB -name '*.jar' \
```
