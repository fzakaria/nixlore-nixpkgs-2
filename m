From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Umami
Date: Mon, 30 Dec 2024 23:16:19 +0000
Message-ID: <172063.c2565999633@nixpkgs.nixlore.dev>
In-Reply-To: <172063@nixpkgs.nixlore.dev>
References: <172063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172063#issuecomment-2565999633
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've managed to get a bit further along

Nix definition
```nix
{ lib
, stdenv
, fetchFromGitHub
, fetchYarnDeps
, fixup-yarn-lock
, mkYarnPackage
, makeWrapper
, writeShellScript
, pkgs
, withPostgresql ? true, postgresql
, prisma
, openssl
}:

mkYarnPackage rec {
  pname = "umami";
  version = "2.15.1";

  nativeBuildInputs = [
    fixup-yarn-lock
    postgresql
    prisma
    openssl
  ];

  src = fetchFromGitHub {
    owner = "mikecao";
    repo = "umami";
    rev = "v${version}";
    hash = "sha256-BYqIGxNJWeJxYV6qZH4nELffl5Yz4pftq30Bvp/tTNw=";
  };

  yarnFlags = [ "--offline" ];

  yarnOfflineCache = fetchYarnDeps {
    yarnLock = "${src}/yarn.lock";
    hash = "sha256-fTvFqyU6CGxeFqC0QYT0G+RrwNwJWkTICY1TIk8ZmYE=";
  };

  env.CYPRESS_INSTALL_BINARY = "0";
  env.NODE_ENV = "production";

  configurePhase = ''
    runHook preConfigure

    export HOME=$(pwd)
    yarn config --offline set yarn-offline-mirror "$yarnOfflineCache"
    fixup-yarn-lock yarn.lock
    yarn install --frozen-lockfile --offline --no-progress --non-interactive
    patchShebangs node_modules/

    runHook postConfigure
  '';

  preBuild = ''
    cp -r db/postgresql prisma
    prisma generate
    echo "" > scripts/copy-db-files.js # doesn't work?

    initdb -A trust $NIX_BUILD_TOP/postgres >/dev/null
    postgres -D $NIX_BUILD_TOP/postgres -k $NIX_BUILD_TOP >/dev/null &
    export PGHOST=$NIX_BUILD_TOP

    echo "Waiting for PostgreSQL to be ready.."
    while ! psql -l >/dev/null; do
      sleep 0.1
    done

    psql -d postgres -tAc 'CREATE USER "umami"'
    psql -d postgres -tAc 'CREATE DATABASE "umami" OWNER "umami"'
    psql 'umami' -tAc "CREATE EXTENSION IF NOT EXISTS pg_trgm"
    psql 'umami' -tAc "CREATE EXTENSION IF NOT EXISTS hstore"

    # Create a temporary home dir to stop bundler from complaining
    mkdir $NIX_BUILD_TOP/tmp_home
    export HOME=$NIX_BUILD_TOP/tmp_home

    # populate DATABASE_URL
    export DATABASE_URL="postgres://umami:umami@$NIX_BUILD_TOP"
  '';

  buildPhase = ''
    runHook preBuild
    yarn --offline build
    runHook postBuild
  '';

  postInstall = let
    run-script = writeShellScript "run" ''
    '';
  in
    ''
    makeWrapper ${run-script} $out/run-umami --set NODE_ENV production
  '';

  packageJSON = "${src}/package.json";

  meta = with lib; {
    description = "simple, easy to use, self-hosted web analytics solution";
    homepage = "https://umami.is/";
    license = licenses.mit;
    maintainers = with maintainers; [ ];
  };
}
```
