From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-http-server: 0.6.1 -> 0.6.2
Date: Wed, 20 Jul 2022 16:51:15 +0000
Message-ID: <182117.r1045375754@nixpkgs.nixlore.dev>
In-Reply-To: <182117@nixpkgs.nixlore.dev>
References: <182117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182117#pullrequestreview-1045375754
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So this release added a vendored OpenSSL dependency, which ideally we'd remove.

Here's how you'd do it:
1. Update `Cargo.toml` to not use the `vendored` feature on the `openssl` crate, and generate a patch (`git diff`) for the change
2. Update the `Cargo.lock` file (`cargo update`)
3. Copy both the patch and the updated `Cargo.lock` to this package's folder
4. Add the patch to `patches`, copy the `Cargo.lock` in `postPatch`, and set `cargoLock.lockFile` to the `Cargo.lock` file

You can look around the repo to see examples of how this is done (like [here](https://github.com/NixOS/nixpkgs/blob/14a9b2760461c50607c8241607125cb2ddf99106/pkgs/servers/binserve/default.nix)), and I'll of course let you know if you did something incorrectly (so don't be afraid to make mistakes). If you need any clarifications on these steps, feel free to let me know.
