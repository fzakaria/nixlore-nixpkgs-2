From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] validatePkgConfig: fix cross-compilation
Date: Sat, 23 Oct 2021 22:42:25 +0000
Message-ID: <141072.c950227578@nixpkgs.nixlore.dev>
In-Reply-To: <141072@nixpkgs.nixlore.dev>
References: <141072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141072#issuecomment-950227578
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think

1. The script should use `$PKG_CONFIG`
2. It should stay non-`buildPackages` like it is today, to match the `propagated-build-inputs` as @roberth mentions
3. The setup hook should always be used as a `nativeBuildinput` (or at least `depBuild*`)

Then it will get the right prefixed `pkg-config`.
