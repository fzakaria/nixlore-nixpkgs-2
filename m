From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: fix cross, enable ppc64le
Date: Sun, 04 Oct 2020 16:05:53 +0000
Message-ID: <99511.c703277085@nixpkgs.nixlore.dev>
In-Reply-To: <99511@nixpkgs.nixlore.dev>
References: <99511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99511#issuecomment-703277085
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you should need that conditional definition of `targetCC`. when host == target, `pkgsHostTarget` should also equal `pkgsTargetTarget`.

Remember that `stdenv` (confusingly) has to tools to build the stage, not the tools built in that stage, so `pkgsTargetTarget.stdenv.cc` in fact would be something like `pkgsHostTarget.{gcc.clang}`.
