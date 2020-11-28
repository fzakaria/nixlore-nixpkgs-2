From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang_odbc not building correctly on OSX/darwin
Date: Sat, 28 Nov 2020 14:27:37 +0000
Message-ID: <94644.c735237454@nixpkgs.nixlore.dev>
In-Reply-To: <94644@nixpkgs.nixlore.dev>
References: <94644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94644#issuecomment-735237454
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I've figured it out.
I added `substituteInPlace lib/odbc/configure.in --replace 'iodbc' 'odbc'` to the preConfigure part in `erlang/generic-builder.nix`. Now the build log looks good and the compilation succeeds.

Although running `nix-shell -I localpkgs=./nixpkgs -p erlang_odbc unixODBC` still fails the test of `odbc:start().`, but this might be due to a caching issue...
