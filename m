From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Thu, 12 May 2022 20:29:48 +0000
Message-ID: <172749.c1125394926@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1125394926
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue I'm working through is this one:
```
$> NIXPKGS_ALLOW_BROKEN=1 nix run --impure .#sile -- --help                                                                                                                                                                ~/projects/nixpkgs

error: builder for '/nix/store/d5s9q2hgpxp3qhwh4qys8mq344a46rrf-lua5.4-compat53-0.7-1.drv' failed with exit code 1;
       last 10 log lines:
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > installing
       > Missing dependencies for compat53 0.7-1:
       >    lua >= 5.1, < 5.4 (not installed)
       >
       > compat53 0.7-1 depends on lua >= 5.1, < 5.4 (not installed)
       >
       > Error: Could not satisfy dependency lua >= 5.1, < 5.4: Rock lua 5.4-1 is already provided by VM or via 'rocks_provided' in the config file.
       For full logs, run 'nix log /nix/store/d5s9q2hgpxp3qhwh4qys8mq344a46rrf-lua5.4-compat53-0.7-1.drv'.
error: 1 dependencies of derivation '/nix/store/0fykn71wjj4jk2mqjcg4khkwxjidpabq-lua-5.4.3-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rg8m4ccf4yzb0i4rr4zp1hqypk64vqvs-sile-0.12.5.drv' failed to build
```
It appears to be unrelated to my change specifically and is perhaps due the compat version being incompatible with the lua version.
