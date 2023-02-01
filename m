From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Wed, 01 Feb 2023 08:03:26 +0000
Message-ID: <200788.c1411616837@nixpkgs.nixlore.dev>
In-Reply-To: <200788@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#issuecomment-1411616837
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing test: `github.com/vercel/turbo/cli/internal/filewatcher`
https://github.com/vercel/turbo/issues/3339
&rarr; remove this test

> Is upstream providing binary releases?

no, https://github.com/vercel/turbo/releases has only source releases

> I found that there are a few extraneous binaries in the final output:
> `next-dev` `node-file-trace` `swc-ast-explorer` `turbopack-create-test-app` `xtask`


https://github.com/vercel/turbo/search?q=next-dev

> the next-dev CLI will keep watching for changes to your application

> next-dev to use in integration test

> The simplest way to run Turbopack's benchmark suite is with the command `cargo bench -p next-dev`.

> to test the Next.js development server, run `cargo run -p next-dev`.

&rarr; external binary, can be moved to separate output


https://github.com/vercel/turbo/search?q=node-file-trace

> additional PATH environment variable to use for spawning the `node-file-trace` process

&rarr; internal binary, shoule be part of the `node-module-trace` npm package

https://github.com/vercel/turbo/search?p=2&q=swc-ast-explorer

&rarr; external binary, can be moved to separate output

https://github.com/vercel/turbo/search?q=turbopack-create-test-app

&rarr; external binary, can be moved to separate output

https://github.com/vercel/turbo/search?q=xtask

> turbo-tooling cargo tasks

> cargo xtask publish

&rarr; external binary, can be moved to separate output

maybe add `turboFull = symlinkJoin ...` with all outputs
