From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql_12: python support missing
Date: Thu, 20 Feb 2025 12:52:21 +0000
Message-ID: <119931.c2671410336@nixpkgs.nixlore.dev>
In-Reply-To: <119931@nixpkgs.nixlore.dev>
References: <119931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119931#issuecomment-2671410336
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to get this working on an [older nixpkgs](https://github.com/NixOS/nixpkgs/blob/1035e58494c2aa89deab5dce4824cf820be3ec3d/pkgs/servers/sql/postgresql/default.nix) commit, and couldn't make use of the newer [pythonSupport](https://github.com/NixOS/nixpkgs/blob/dfd9fbdc069685c82a1d0171fb5ab2914aa6a16a/pkgs/servers/sql/postgresql/generic.nix) override.

Thanks to comments and commits by @marsam @hrdinka @wolfgangwalther and others, I could successfully introduce `plpython3u` into `postgresql_12` (with extensions), using the following overlay:

```nix
final: prev: rec {

  my_python = prev.python310.withPackages (ps: [ 
    ps.pyjwt 
  ]);

  my_postgres = (prev.postgresql_12.overrideAttrs (attrs: {

    buildInputs = attrs.buildInputs ++ [ my_python ];
    configureFlags = attrs.configureFlags ++ [ "--with-python" ];

    # inform the postgres build step about the location of python
    PYTHON = "${my_python}/bin/python3"; 

    # ensures that postgres prefers the "bundled" python environment
    postFixup = attrs.postFixup + ''
      wrapProgram "$out/bin/postgres" \
        --set PYTHONPATH "${my_python}/${my_python.sitePackages}" \
        --prefix PATH ":" "${my_python}/bin"
    '';

  })).override {
    # a necessary step to ensure that withPackages brings plpython3u along for
    # the ride
    this = final.my_postgres;
  };

  # use this attribute for a postgres with plpython3u support and pgtap
  my_postgres_with_ext = my_postgres.withPackages (ps: [
    ps.pgtap
  ]);

}
```

The following sql will demonstrate that the correct interpreter and PYTHONPATH is used, and that imports work:

```sql
set role postgres;

create extension if not exists plpython3u;

create or replace function test_python() returns text
as $$
  import sys
  import jwt
  encoded = jwt.encode({"some": "payload"}, "secret", algorithm="HS256")
  return f"{encoded} {sys.executable} {sys.path}"
$$ language plpython3u;

select test_python();
```

Related links:

1. https://www.postgresql.org/docs/current/install-make.html#CONFIGURE-ENVVARS-PYTHON
1. https://wiki.nixos.org/wiki/Python#Troubleshooting
1. https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md
1. https://ryantm.github.io/nixpkgs/languages-frameworks/python/#python
1. https://github.com/NixOS/nixpkgs/blob/0a510bcc582a11f2ba1d4f77cbbfc47408018981/pkgs/applications/video/kodi/unwrapped.nix#L222-L225
1. https://github.com/NixOS/nixpkgs/blob/212372f68568d85d4e77b4a7411409ecd8e36e66/pkgs/development/tools/mysql-shell/8.nix#L139
1. https://github.com/NixOS/nixpkgs/commit/6af01120a6e861527d5a8a3e4fc3f875730ac1ea
1. https://github.com/NixOS/nixpkgs/commit/b6773ad79eb3bc735e3a8d6c230240b327d1254c
1. https://github.com/NixOS/nixpkgs/commit/2c7d7d13b61c16f0da9dc6d53cd4ee17004cc31f
1. https://github.com/NixOS/nixpkgs/pull/280959
1. https://github.com/PostgREST/postgrest/pull/3222
1. https://github.com/NixOS/nixpkgs/commits/master/pkgs/servers/sql/postgresql/default.nix
1. https://github.com/NixOS/nixpkgs/commits/master/pkgs/servers/sql/postgresql/generic.nix
1. https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/generic.nix
1. https://github.com/NixOS/nixpkgs/blob/005a253cb21061f969b4d2cebffb023e30546303/pkgs/servers/sql/postgresql/default.nix
1. https://github.com/NixOS/nixpkgs/blob/1035e58494c2aa89deab5dce4824cf820be3ec3d/pkgs/servers/sql/postgresql/default.nix
1. https://github.com/NixOS/nixpkgs/blob/dfd9fbdc069685c82a1d0171fb5ab2914aa6a16a/pkgs/servers/sql/postgresql/generic.nix
