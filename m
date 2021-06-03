From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 07:43:08 +0000
Message-ID: <125350.rc644562469@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644562469
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        # correct permissions so that typedb and the user can write there
> +        chmod -R u+rw ${typedbHome}
> +        chmod u+x ${typedbHome}/typedb
> +      fi;
> +      ${typedbHome}/typedb \$@;
> +    " > $out/typedb
> +
> +    chmod +x $out/typedb

Please try to make it work without copying the whole package into home.
A quick search in the docs shows that there's a `server.data` config item and a `TYPEDB_HOME` variable. I would assume that these can be used with an immutable installation. After all, on other distros it's installed in `/usr` where it's also not mutable.
The documentation I've found (quickly) is a bit terse, but here it is https://docs.vaticle.com/docs/running-typedb/configuration#where-data-is-stored
