From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Tue, 13 Jul 2021 22:04:42 +0000
Message-ID: <125350.rc669141152@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r669141152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +    cat ${typedbWrapper} > $out/bin/typedb
> +    echo "$out/typedb \"\$@\" --data=\$TYPEDB_SERVER_DATA --logs=\$TYPEDB_SERVER_LOGS --port=\$TYPEDB_SERVER_PORT" >> $out/bin/typedb
> +    patch $out/bin/typedb typedb_wrapper.patch
> +
> +    chmod u+x $out/bin/typedb
> +    rm typedb_java.patch
> +    rm typedb_wrapper.patch

```suggestion
    #patch before install
    echo '${javaPatch}' > typedb_java.patch
    echo '${typedb-wrapper-patch}' > typedb_wrapper.patch
    patch ./typedb typedb_java.patch

    mkdir -p $out/bin
    cp -r ./* $out

    cat ${typedbWrapper} > $out/bin/typedb
    echo "$out/typedb \"\$@\" --data=\$TYPEDB_SERVER_DATA --logs=\$TYPEDB_SERVER_LOGS --port=\$TYPEDB_SERVER_PORT" >> $out/bin/typedb
    patch $out/bin/typedb typedb_wrapper.patch

    chmod u+x $out/bin/typedb
    rm typedb_java.patch typedb_wrapper.patch
```
