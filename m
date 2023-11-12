From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sun, 12 Nov 2023 19:47:50 +0000
Message-ID: <234470.rc1390470455@nixpkgs.nixlore.dev>
In-Reply-To: <234470.rc1208078545@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.rc1208078545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1390470455
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -0,0 +1,70 @@
> [...]
> +    make -C src/common install
> +    make -C src/include install
> +    make -C src/interfaces/libpq install
> +    make -C src/port install
> +
> +    mkdir -p $dev/{bin,lib}
> +    mv $out/bin/pg_config $dev/bin/pg_config
> +    mv $out/lib/*.a $dev/lib/

I tried build this simple program with this libpq (taken from a configure script):
```c
extern char PQconnectdb();
int
main (void)
{
PQconnectdb()
  ;
  return 0;
}
```
(build with `-lpq`)
and it gives me a huge number of undefined references. It turns out the the static library is used, which needs all of its dependencies.

Do we really need the static library to exist at all?
