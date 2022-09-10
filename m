From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb-6_0: init at 6.0.1
Date: Sat, 10 Sep 2022 18:49:32 +0000
Message-ID: <190548.rc967689526@nixpkgs.nixlore.dev>
In-Reply-To: <190548.rc967687509@nixpkgs.nixlore.dev>
References: <190548@nixpkgs.nixlore.dev> <190548.rc967687509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190548#discussion_r967689526
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -11,17 +30,49 @@ with lib;
> [...]
> +        setuptools
> +      ]);
> +
> +      # 4.2 < mongodb <= 5.0.x needs scons 3.x built with python3
> +      scons = sconsPackages.scons_3_1_2.override { python = python3; };
> +
> +      mozjsVersion = "60";
> +      mozjsReplace = "defined(HAVE___SINCOS)";

It's different for versions <4.2 (one underscore instead of three for
`mozjsReplace` for example).

Dropping the old versions should simplify things but this is out of the scope
of this pull request.
