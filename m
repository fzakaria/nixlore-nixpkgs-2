From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint shells out to go
Date: Thu, 24 Nov 2022 11:13:05 +0000
Message-ID: <202592.c1326305193@nixpkgs.nixlore.dev>
In-Reply-To: <202592@nixpkgs.nixlore.dev>
References: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1326305193
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not looking to handle every scenario, I am more concerned with determinism and shipping broken packages. I get that optional dependencies are one thing, but `golangci-lint` does not function without `go`, and there is no indicating from the derivation that you MUST include a go binary in `PATH`.

I am also concerned that different maintainers have different policies on this, especially as it is undocumented, since it means that you do not know if a derivation is missing core dependencies. going to cc the reviewer that has merged a bunch of my changes: @SuperSandro2000.

meta question, why is having a dependency on `kubectl` or any binary dependency confusing, problematic, and difficult to override (seemed easy enough [above](https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1326178987))? especially, when this is exactly how it works for linked linked libraries?
