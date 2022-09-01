From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoModule`: Binaries are not stripped by default. Proposal to add `-s -w` ldflags by default
Date: Thu, 01 Sep 2022 05:25:06 +0000
Message-ID: <177698.c1233757001@nixpkgs.nixlore.dev>
In-Reply-To: <177698@nixpkgs.nixlore.dev>
References: <177698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1233757001
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alpine have recently removed `-s -w` `ldflags` from all packages as it was already handled by the strip in their build tooling. Rather than setting these flags we should find out why ours doesn't cover this and fix it. This would also be the more complete fix as setting default `ldflags` in `buildGo{Module,Package}` would only have worked for packages that don't override the default `buildPhase`.
