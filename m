From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbadger: init at 11.5
Date: Sat, 08 May 2021 22:45:01 +0000
Message-ID: <122222.rc628805256@nixpkgs.nixlore.dev>
In-Reply-To: <122222.patch.e6d63982d906@nixpkgs.nixlore.dev>
References: <122222@nixpkgs.nixlore.dev> <122222.patch.e6d63982d906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122222#discussion_r628805256
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    patchShebangs ./pgbadger
> +  '';
> +
> +  outputs = [ "out" ];
> +
> +  PERL_MM_OPT = "INSTALL_BASE=${placeholder "out"}";
> +
> +  buildInputs = [ which bzip2 PodMarkdown ];

I think which and bzip2 are just checkInputs - although the downside of that is it means that all the used compression utilities are just runtime $PATH deps. Maybe that's alright, though?
