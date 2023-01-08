From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nailgun: split into client and server
Date: Sun, 08 Jan 2023 00:27:20 +0000
Message-ID: <204732.rc1064063740@nixpkgs.nixlore.dev>
In-Reply-To: <204732.rc1063515067@nixpkgs.nixlore.dev>
References: <204732@nixpkgs.nixlore.dev> <204732.rc1063515067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204732#discussion_r1064063740
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nailgun/default.nix b/pkgs/development/tools/nailgun/default.nix
> @@ -8,33 +8,56 @@ let
> [...]
> +      inherit license homepage platforms maintainers;
> +      description = "Client for running Java programs from the command line without incurring the JVM startup overhead";
> +    };
> +  };
> +in
> +symlinkJoin rec {
> +  pname = "nailgun";
> +  inherit client server version;

... What? It was [added in 2017](https://github.com/NixOS/nixpkgs/commit/649a036dccfd2f23179582c3b995046833bd0b26).
