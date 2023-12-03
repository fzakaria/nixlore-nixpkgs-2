From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cre2: propagate re2 input
Date: Sun, 03 Dec 2023 04:45:02 +0000
Message-ID: <252995.rc1413001756@nixpkgs.nixlore.dev>
In-Reply-To: <252995.patch.b6c6499344bb@nixpkgs.nixlore.dev>
References: <252995@nixpkgs.nixlore.dev> <252995.patch.b6c6499344bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252995#discussion_r1413001756
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cre2/default.nix b/pkgs/development/libraries/cre2/default.nix
> @@ -17,7 +17,8 @@ stdenv.mkDerivation rec {
>      libtool
>      pkg-config
>    ];
> -  buildInputs = [ re2 texinfo ];
> +  buildInputs = [ texinfo ];
> +  propagatedBuildInputs = [ re2 ];

personally, I'm not a fan of using `propagatedBuildInputs`, it doesn't play well with cross compilation and overrides.
