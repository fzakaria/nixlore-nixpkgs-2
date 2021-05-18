From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_16: alias to julia_16-bin
Date: Tue, 18 May 2021 07:02:11 +0000
Message-ID: <123395.c842908418@nixpkgs.nixlore.dev>
In-Reply-To: <123395@nixpkgs.nixlore.dev>
References: <123395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123395#issuecomment-842908418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how I feel about this, so please bear with me. We now have source builds and [binary releases](https://github.com/NixOS/nixpkgs/pull/123188) packaged for v1.0.x and v1.y.z: `1.0.nix`, `1.5.nix`, `1.0-bin.nix`, and `1.6-bin.nix`, which maps to: `julia_10`, `julia_15`, `julia_10-bin`, and `julia_16-bin`. Also, with the shorthands: `julia`, `julia-lts`, `julia-stable`, `julia-lts-bin`, `julia-stable-bin`. My interpretation of this suggestion is that you (@samuela and I think also @GTrunSec) see the “main” packages as the ones without the `-bin` suffix. While from my perspective the suffix indicates a non-source package, as the default assumption would be that it is built from source – note that this is not true for example for packages where no source is available though.

Thus, I think this opens up a wider discussion. How do we get the naming right not to confuse users and how do we attempt to get the “best” derivations to our users? Especially as I suspect they care very little for our packaging and package naming ordeals. To me, the default entry points would be: `julia`, `julia-lts`, and `julia-stable`. So would it not make more sense to point `julia-stable` to `julia_16-bin`?
