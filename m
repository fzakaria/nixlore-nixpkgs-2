From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions/rust-analyzer: pin rollup dep to avoid regression.
Date: Sun, 08 Aug 2021 13:04:03 +0000
Message-ID: <133122.c894794601@nixpkgs.nixlore.dev>
In-Reply-To: <133122@nixpkgs.nixlore.dev>
References: <133122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133122#issuecomment-894794601
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yaymukund 
> I feel it would save us a lot of trouble if we also used the extension's package-lock.json to generate rust-analyzer-build-deps. Is there a reason we don't already do this?

Currently we resolve all node packages in nixpkgs together at once, ignoring locks, into a bundled `node-packages.nix`. It is to reduce the number of node packages referenced and reuse them as possible. Upstream lock files are usually locked at different time and seldomly update. If we use individual lock files for packages, there would be various versions of each dependency being referenced. It would make the overall closure quite huge and break the goal of reusing and sharing packages as possible.
