From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 06 Aug 2022 13:36:12 +0000
Message-ID: <183717.rc939529473@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.a2ac470fb209@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.a2ac470fb209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r939529473
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnss-mysql/default.nix b/pkgs/os-specific/linux/libnss-mysql/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "saknopper";
> +    repo = "libnss-mysql";
> +    rev = "v${version}";
> +    sha256 = "1fhsswa3h2nkhjkyjxxqnj07rlx6bmfvd8j521snimx2jba8h0d6";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ libmysqlclient which ];

Assuming that `which` is needed for https://github.com/saknopper/libnss-mysql/blob/1a30e1c8966e349569bb1957d5aacbe162e05231/m4/mysql.m4#L58 it should actually be in `nativeBuildInputs` or am I missing something?
