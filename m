From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 11 May 2021 07:46:05 +0000
Message-ID: <121555.c838009069@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-838009069
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I am a bit confused. As far as I know `rebar3 compile` builds stuff into `_build/default/lib/$APP/ebin` directory for each APP present in the project. Since `buildRebar3` does use `rebar3 compile` under the hood, the beam files also land inside `_build` directory. IIUC this makes it not possible to distinguish between rebar3- and mix-built dependencies.

For `rebar3`, If there's a `_checkout` directory with a dependency, the dependency gets compiled in place and then both path types `_build/default/lib/$APP/ebin` and `_checkouts/$APP/ebin` show up in the output of `code:get_path()`.
