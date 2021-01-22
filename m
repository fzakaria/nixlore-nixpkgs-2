From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxopts: init at 2.2.1
Date: Fri, 22 Jan 2021 10:05:11 +0000
Message-ID: <110441.rc562522055@nixpkgs.nixlore.dev>
In-Reply-To: <110441.patch.c4d9c37cb788@nixpkgs.nixlore.dev>
References: <110441@nixpkgs.nixlore.dev> <110441.patch.c4d9c37cb788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110441#discussion_r562522055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxopts/default.nix b/pkgs/development/libraries/cxxopts/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v" + version;
> +    sha256 = "0d3y747lsh1wkalc39nxd088rbypxigm991lk3j91zpn56whrpha";
> +  };
> +
> +  buildInputs = lib.optional enableUnicodeHelp [ icu.dev ];
> +  cmakeFlags = lib.optional enableUnicodeHelp [ "-DCXXOPTS_USE_UNICODE_HELP=TRUE" ];
> +  nativeBuildInputs = [ cmake ] ++ lib.optional enableUnicodeHelp [ pkg-config ];
> +

```suggestion
  nativeBuildInputs = [ cmake ] ++ lib.optional enableUnicodeHelp [ pkg-config ];

  doCheck = true;

```
