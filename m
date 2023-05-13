From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 12:25:15 +0000
Message-ID: <231127.rc1192975455@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1190348944@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1190348944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1192975455
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    ./no_make_in_runtime.patch
> +  ];
> +
> +  sourceRoot = "source/UnixBench";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildInputs = [ perl ];

Perl exists there to tell `patchShebang` the correct path to use. Placing it in nativeBuildInputs does not work.
