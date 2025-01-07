From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Umami
Date: Tue, 07 Jan 2025 19:13:39 +0000
Message-ID: <172063.c2576040641@nixpkgs.nixlore.dev>
In-Reply-To: <172063@nixpkgs.nixlore.dev>
References: <172063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172063#issuecomment-2576040641
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we get as far as prisma generate in my variation of @tecosaur s definition: https://github.com/NixOS/nixpkgs/compare/master...elikoga:umami-2

I created a draft PR so we can track a bit of development and give some people write access: https://github.com/NixOS/nixpkgs/pull/371889

```shell
@nix { "action": "setPhase", "phase": "buildPhase" }
Prisma schema loaded from prisma/schema.prisma
[Error: EACCES: permission denied, mkdir '/nix/store/wkgz8bh8gdb3v4wqr0i4k7lg03q4ij6b-prisma-6.0.1/lib/prisma/packages/cli/engines'] {
  errno: -13,
  code: 'EACCES',
  syscall: 'mkdir',
  path: '/nix/store/wkgz8bh8gdb3v4wqr0i4k7lg03q4ij6b-prisma-6.0.1/lib/prisma/packages/cli/engines'
}

✔ Generated Prisma Client (v5.22.0) to ./node_modules/@prisma/client in 117ms

Start by importing your Prisma Client (See: https://pris.ly/d/importing-client)

Tip: Want to react to database changes in your app as they happen? Discover how with Pulse: https://pris.ly/tip-1-pulse


warn Versions of prisma@6.0.1 and @prisma/client@5.22.0 don't match.
This might lead to unexpected behavior.
Please make sure they have the same version.
Waiting for PostgreSQL to be ready..
psql: error: connection to server on socket "/build/.s.PGSQL.5432" failed: No such file or directory
	Is the server running locally and accepting connections on that socket?
2025-01-07 18:58:29.034 UTC [865] LOG:  starting PostgreSQL 17.2 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 14.2.1 20241116, 64-bit
2025-01-07 18:58:29.034 UTC [865] LOG:  listening on IPv4 address "127.0.0.1", port 5432
2025-01-07 18:58:29.047 UTC [865] LOG:  listening on Unix socket "/build/.s.PGSQL.5432"
2025-01-07 18:58:29.072 UTC [870] LOG:  database system was shut down at 2025-01-07 18:58:25 UTC
2025-01-07 18:58:29.083 UTC [865] LOG:  database system is ready to accept connections
CREATE ROLE
CREATE DATABASE
CREATE EXTENSION
CREATE EXTENSION
Executing yarnBuildHook
yarn run v1.22.22
$ npm-run-all check-env build-db check-db build-tracker build-geo build-app
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ node scripts/check-env.js
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ npm-run-all copy-db-files build-db-client
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ node scripts/copy-db-files.js
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
$ prisma generate
> Downloading Prisma engines for Node-API for debian-openssl-3.0.x [] 0%Error: request to https://binaries.prisma.sh/all_commits/605197351a3c8bdd595af2d2a9bc3025bca48ea2/debian-openssl-3.0.x/libquery_engine.so.node.gz.sha256 failed, reason: getaddrinfo EAI_AGAIN binaries.prisma.sh
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
ERROR: "build-db-client" exited with 1.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
ERROR: "build-db" exited with 1.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
