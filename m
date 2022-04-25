From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages from `nodePackages_latest` don't result in executables in $PATH.
Date: Mon, 25 Apr 2022 14:24:22 +0000
Message-ID: <145432.c1108646055@nixpkgs.nixlore.dev>
In-Reply-To: <145432@nixpkgs.nixlore.dev>
References: <145432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145432#issuecomment-1108646055
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what OP's problem actually is because I'm not sure what the current nixpkg's master node packages are built with. As I said, the master claims that it has 1.10.0, but that package **is actually** 1.9.0. And there was a PR to update all of the node packages but that isn't even merged.

My experiments show that a combination of behaviour changes with `npm install` (from npm 6 to npm 8) and `node2nix` has resulted it in no longer making the bin executable symlinks. So I'm not sure what the fix will be.

While we wait on upstream to figure it out, I've ended up with duct-tape solution using `jq` to directly parse out the package.json information to produce executable symlinks: https://github.com/MatrixAI/TypeScript-Demo-Lib/pull/37#issuecomment-1108639198
