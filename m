From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cqrlog: init at 2.5.2
Date: Tue, 16 Feb 2021 11:47:39 +0000
Message-ID: <113228.rc576762914@nixpkgs.nixlore.dev>
In-Reply-To: <113228.rc576588253@nixpkgs.nixlore.dev>
References: <113228@nixpkgs.nixlore.dev> <113228.rc576588253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113228#discussion_r576762914
X-GitHub-Login: SCOTT-HAMILTON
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

I don't know if this was what you were looking for https://github.com/NixOS/nixpkgs/blob/64890ee669b7e41d0761348e3961dd0186b1d2ca/pkgs/applications/radio/cqrlog/default.nix#L90-L92
