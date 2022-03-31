From: "arriven" <arriven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint not working with go1.18
Date: Thu, 31 Mar 2022 20:35:50 +0000
Message-ID: <166700.c1085078818@nixpkgs.nixlore.dev>
In-Reply-To: <166700@nixpkgs.nixlore.dev>
References: <166700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166700#issuecomment-1085078818
X-GitHub-Login: arriven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jumping into `nix-shell` and building it with `GOBIN=$(pwd) go install github.com/golangci/golangci-lint/cmd/golangci-lint@v1.45.2` works but it's definitely not a nix way. With some additional digging I feel like the problem is that nix downloads most packages from the cache and doesn't detect go override as critical to retrigger the build (it did rebuild kubectl). Currently looking into what's the difference between kubectl nix derivation and golangci-lint or how I can disable nix cache for one particular package in a declarative way
