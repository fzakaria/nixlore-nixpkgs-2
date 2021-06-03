From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 07:44:11 +0000
Message-ID: <125350.rc644563205@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644563205
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        cp -r $out/${typedbDir}/* ${typedbHome};
> +
> +        # correct permissions so that typedb and the user can write there
> +        chmod -R u+rw ${typedbHome}
> +        chmod u+x ${typedbHome}/typedb
> +      fi;
> +      ${typedbHome}/typedb \$@;
> +    " > $out/typedb

```suggestion
    " > $out/bin/typedb
```

So it can be found on `PATH`. (If you still need a wrapper, see comment below)
