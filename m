From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run toString on lists in env to allow lists in env
Date: Tue, 28 Feb 2023 04:33:23 +0000
Message-ID: <217962.c1447561605@nixpkgs.nixlore.dev>
In-Reply-To: <217962@nixpkgs.nixlore.dev>
References: <217962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217962#issuecomment-1447561605
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I was asked to add a comment here after a discussion earlier today.)

I don't exactly *know* if it is desirable or undesirable to handle lists in `env.*`. Here are my thoughts for end-users authoring using `stdenv.mkDerivation`.

I think it is cumbersome as a public API to externalize building lists of things as strings.

I do not think it is confusing for lists in `env` to end-up flattened using the same semantics as Nix `derivation`s, as it is the expected behaviour for derivations.

My opinion is that we probably should follow those semantics here, as `env.*` is AFAIUI the direct replacement to adding misc. environment variables to the bare derivation attributes. This would be the least diruptive change to do for end-users; migrating from bare attrs to `env.*` should be limited to adding the existing constructs to the `env` attribute.
