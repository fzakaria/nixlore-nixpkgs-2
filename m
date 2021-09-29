From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Guile: init at 3.0
Date: Wed, 29 Sep 2021 11:27:36 +0000
Message-ID: <139858.rc718413635@nixpkgs.nixlore.dev>
In-Reply-To: <139858.patch.8572e8818f5a@nixpkgs.nixlore.dev>
References: <139858@nixpkgs.nixlore.dev> <139858.patch.8572e8818f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139858#discussion_r718413635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0.nix b/pkgs/development/interpreters/guile/2.0.nix
> @@ -1,96 +1,131 @@
> [...]
> -
> -      # See below.
> -      "--without-threads"
> -    ];
> +  configureFlags = [
> +    "--with-libreadline-prefix"
> +  ]
> +  ++ lib.optionals stdenv.isSunOS [

```suggestion
  ] ++ lib.optionals stdenv.isSunOS [
```
