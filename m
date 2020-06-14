From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p go sets GOPATH to readonly dir
Date: Sun, 14 Jun 2020 11:24:27 +0000
Message-ID: <90136.c643753202@nixpkgs.nixlore.dev>
In-Reply-To: <90136@nixpkgs.nixlore.dev>
References: <90136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90136#issuecomment-643753202
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note generally speaking this is a problem with `nix-shell` that it executes hooks that are needed during build-time, while they're typically not needed during run-time.

We don't need `GOPATH` for building. It was introduced historically for `nix-shell` usage. `buildGoModule` and `buildGoPackage` have their own mechanism for bringing packages into scope.
