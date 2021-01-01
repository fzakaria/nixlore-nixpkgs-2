From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Fri, 01 Jan 2021 21:55:46 +0000
Message-ID: <108164.rc550811309@nixpkgs.nixlore.dev>
In-Reply-To: <108164.patch.6a2c5d1945f4@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev> <108164.patch.6a2c5d1945f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#discussion_r550811309
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/solanum/default.nix b/pkgs/servers/irc/solanum/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildInputs = [
> +    openssl
> +    sqlite
> +  ];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    make check

`doCheck` should be sufficient as the default checkPhase already tries both `make test` and `make check`.
