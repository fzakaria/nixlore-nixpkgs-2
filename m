From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Thu, 25 Aug 2022 19:35:07 +0000
Message-ID: <188035.c1227681465@nixpkgs.nixlore.dev>
In-Reply-To: <188035@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#issuecomment-1227681465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It relies on Go to have a stable output of the vendor directory, something that isn't guaranteed and have at times been broken by upstream changes.

It is guaranteed for the same minor version and I am not convinced that this would not happen with gomod2nix because of go's strictness. 

> * it redownloads the _entire_ dependency graph for every little package change and doesn't have any sharing between derivations.

node2nix has the same sharing logic but because of pinning and the very big javascript ecosystem it usually has not much effect and caused nixpkgs to not recurse nodePackages by default to improve evaluation time. This can't get this worse with this and since the go ecoysystem has less packages this could actually achieve some reusage.

> Additionally I'm hoping that we can kill off `buildGoModule` within a few release cycles and stop recommending it.

Did you do some testing with big go.mod files and how they behave like https://github.com/golangci/golangci-lint/blob/master/go.mod and more complex ones like https://github.com/open-policy-agent/gatekeeper/blob/master/go.mod ?
