From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 17:19:29 +0000
Message-ID: <231127.rc1193015865@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1193015432@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1193015432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193015865
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    targetPackages.stdenv.cc
> +    gnugrep
> +    gawk
> +  ] ++ lib.optionals withX11perf [
> +    xorg.x11perf
> +  ];
> +
> +  makeFlags = lib.optionals withGL [ "GRAPHIC_TESTS=defined" ];

Is this by default in the cross stdenv? (If it's not, why?)
