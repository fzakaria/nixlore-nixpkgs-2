From: "carloaromando" <carloaromando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: fix build and update to v2.0.2
Date: Thu, 09 Nov 2023 11:10:17 +0000
Message-ID: <253235.c1803629245@nixpkgs.nixlore.dev>
In-Reply-To: <253235@nixpkgs.nixlore.dev>
References: <253235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253235#issuecomment-1803629245
X-GitHub-Login: carloaromando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrisportela
I tried to build this `coder` version on my `x86_64-darwin` machine but it fails with this log:
```
> coder-v2@ build /private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site
> NODE_ENV=production pnpm vite build

failed to load config from /private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/vite.config.ts
error during build:
Error: The package "@esbuild/darwin-x64" could not be found, and is needed by esbuild.

If you are installing esbuild with npm, make sure that you don't specify the
"--no-optional" or "--omit=optional" flags. The "optionalDependencies" feature
of "package.json" is used by esbuild to install the correct binary executable
for your current platform.
    at generateBinPath (/private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/esbuild@0.18.17/node_modules/esbuild/lib/main.js:1898:15)
    at esbuildCommandAndArgs (/private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/esbuild@0.18.17/node_modules/esbuild/lib/main.js:1968:33)
    at ensureServiceIsRunning (/private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/esbuild@0.18.17/node_modules/esbuild/lib/main.js:2132:25)
    at build (/private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/esbuild@0.18.17/node_modules/esbuild/lib/main.js:2024:26)
    at bundleConfigFile (file:///private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/vite@4.4.2_@types+node@18.17.0/node_modules/vite/dist/node/chunks/dep-8609dc5d.js>
    at loadConfigFromFile (file:///private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/vite@4.4.2_@types+node@18.17.0/node_modules/vite/dist/node/chunks/dep-8609dc5d.>
    at resolveConfig (file:///private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/vite@4.4.2_@types+node@18.17.0/node_modules/vite/dist/node/chunks/dep-8609dc5d.js:65>
    at build (file:///private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/vite@4.4.2_@types+node@18.17.0/node_modules/vite/dist/node/chunks/dep-8609dc5d.js:47740:26)
    at CAC.<anonymous> (file:///private/tmp/nix-build-coder-2.0.2-go-modules.drv-0/source/site/node_modules/.pnpm/vite@4.4.2_@types+node@18.17.0/node_modules/vite/dist/node/cli.js:822:15)
 ELIFECYCLE  Command failed with exit code 1.
/nix/store/w2gc3yd1jgns9mi2f7fscvn9gs83b0ps-stdenv-darwin/setup: line 153: pop_var_context: head of shell_variables not a function context
```
