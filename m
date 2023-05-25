From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit 1.14.0 -> 1.16.0
Date: Thu, 25 May 2023 19:04:33 +0000
Message-ID: <231265.c1563378442@nixpkgs.nixlore.dev>
In-Reply-To: <231265@nixpkgs.nixlore.dev>
References: <231265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231265#issuecomment-1563378442
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt 1.14.0 would build on those platforms, if 1.16.0 doesn't build.

As those aren't cross compilations (which pgrx doesn't really support yet), I really don't know what is going wrong.

Maybe something is wrong with pgx-pg-sys and it's bindgen usage ... but I really don't know.

`nix build nixpkgs#legacyPackages.x86_64-darwin.postgresql_15` downloads postgresql_15 darwin build for me and
its headers seem to mention the symbols, which are reported as missing in the error message.

Someone with more darwin knowledge and a darwin machine might be able to debug this?
