From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Mon, 08 Jun 2020 08:15:10 +0000
Message-ID: <89563.c640444488@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-640444488
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point `import-cargo` is not usuable in nixpkgs. It uses `builtins.fetchGit` which has an impure dependency on git during evaluation. We don't allow builtin fetcher during evaluation. Also currently the code is delivered as a nix flakes, which is considered experimental.
