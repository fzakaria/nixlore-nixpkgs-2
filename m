From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sat, 27 May 2023 17:48:53 +0000
Message-ID: <234470.rc1208078917@nixpkgs.nixlore.dev>
In-Reply-To: <234470.patch.0410194b4d5d@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.patch.0410194b4d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1208078917
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -0,0 +1,70 @@
> [...]
> +, tzdata
> +, gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "libpq";
> +  version = postgresql.version;
> +  src = postgresql.src;

Not entirely sure this is a great idea, but it's convenient for sure.
