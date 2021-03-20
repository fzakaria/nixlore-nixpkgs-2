From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sat, 20 Mar 2021 23:12:00 +0000
Message-ID: <117073.rc598174811@nixpkgs.nixlore.dev>
In-Reply-To: <117073.patch.19225b869015@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev> <117073.patch.19225b869015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#discussion_r598174811
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/inspircd/default.nix b/pkgs/servers/irc/inspircd/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +    "ssl_gnutls"
> +  ] ++ lib.optionals (compatible lib stdenv.cc.libc) libcModules;
> +
> +in
> +
> +{ lib
> +, stdenv
> +, fetchFromGitHub

I’d move the package header to the top, to not confuse any automatic scripts people might run.
