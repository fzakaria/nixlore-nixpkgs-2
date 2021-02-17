From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cqrlog: init at 2.5.2
Date: Wed, 17 Feb 2021 02:02:40 +0000
Message-ID: <113228.rc577273766@nixpkgs.nixlore.dev>
In-Reply-To: <113228.rc576588253@nixpkgs.nixlore.dev>
References: <113228@nixpkgs.nixlore.dev> <113228.rc576588253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113228#discussion_r577273766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cqrlog/default.nix b/pkgs/applications/radio/cqrlog/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    "FPC=fpc"
> +    "PP=fpc"
> +    "DESTDIR=$(out)"
> +  ];
> +
> +  postFixup = ''
> +    # Needed for sqldb to find and load libmysqlclient
> +    patchelf --add-needed "${mysql57}/lib/libmysqlclient.so.20" "$out/bin/.cqrlog-wrapped"

Yeah, we probably want to use it or this package breaks on the next abi bump of libmysqlclient
