From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trino-python-client: init at 0.322.0
Date: Sun, 16 Apr 2023 13:28:40 +0000
Message-ID: <226258.rc1167924989@nixpkgs.nixlore.dev>
In-Reply-To: <226258.patch.0e72f5fab962@nixpkgs.nixlore.dev>
References: <226258@nixpkgs.nixlore.dev> <226258.patch.0e72f5fab962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226258#discussion_r1167924989
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  passthru = {
> +    optional-dependencies = rec {
> +      kerberos = [ requests-kerberos ];
> +      sqlalchemy = [ sqlalchemy ];
> +      external-authentication-token-cache = [ keyring ];
> +      all = kerberos ++ sqlalchemy;
> +    };
> +  };

```suggestion
  passthru.optional-dependencies = lib.fix (self: {
    kerberos = [
    	requests-kerberos
    ];
    sqlalchemy = [
    	sqlalchemy
    ];
    external-authentication-token-cache = [
      keyring
    ];
    all = self.kerberos ++ self.sqlalchemy;
  });
```

Using `rec` here is problematic. Creating a fix point here makes sure you reference the correct `sqlalchemy` in `all`.
