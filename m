From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npmHooks.npmConfigHook: add npmRoot option
Date: Thu, 18 May 2023 18:50:48 +0000
Message-ID: <230991.r1433274544@nixpkgs.nixlore.dev>
In-Reply-To: <230991@nixpkgs.nixlore.dev>
References: <230991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230991#pullrequestreview-1433274544
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do the other hooks need `pushd`/`popd` too?

> 1. Do we want `src = "${src}/foo"` or `sourceRoot` to be the only way to integrate `fetchNpmDeps` into this (which either only supports directory sources, or has bad UX.), or should we add support for something else?

I think we should allow `fetchNpmDeps` to accept an `npmRoot` as well so that people can just `inherit npmRoot;` in their fetcher. I suppose it doesn't need `pushd`/`popd` for that and can just specify an absolute path to the `package-lock.json`
