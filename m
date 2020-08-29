From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] emscripten: 1.39.1 -> 2.0.1
Date: Sat, 29 Aug 2020 09:08:17 +0000
Message-ID: <96555.c683262097@nixpkgs.nixlore.dev>
In-Reply-To: <96555@nixpkgs.nixlore.dev>
References: <96555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96555#issuecomment-683262097
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the required node dependencies for the acorn optimizer.  Now `emscriptenPackages.zlib` builds successfully.

The node dependencies are built in a somewhat idiosyncratic way.  Upstream apparently has a `package.json` file, but this is only used to list the dependencies.  It does not even include a name or version.  Therefore I'm using the `mkYarnModule` from yarn2nix to build only the `node_modules` directory.  The generated wrappers then set the `NODE_PATH` environment variable manually.
