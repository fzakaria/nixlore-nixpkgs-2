From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sat, 09 Dec 2023 14:15:51 +0000
Message-ID: <234470.rc1421427022@nixpkgs.nixlore.dev>
In-Reply-To: <234470.rc1208078917@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.rc1208078917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1421427022
X-GitHub-Login: Ma27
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

If there's no source tarball dedicated for `libpq`, then there's not much we can do about this anyways because the full src tarball would still be in the build closure.
