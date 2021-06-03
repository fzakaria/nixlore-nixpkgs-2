From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 03 Jun 2021 11:38:59 +0000
Message-ID: <125350.rc644719320@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc644563205@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc644563205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r644719320
X-GitHub-Login: haskie-lambda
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

dont need a wrapper script anymore...
