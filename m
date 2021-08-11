From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 10:31:46 +0000
Message-ID: <133482.c896707696@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896707696
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ld: unknown option: -mmacosx-version-min=10.12
> Warning: ExtUtils::CBuilder not installed or no compiler detected

this might be fixed by `perlPreHook = lib.optionalString stdenv.isDarwin "export LD=$CC";`

(unable to test on darwin at the moment)
