From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 29 May 2023 20:40:54 +0000
Message-ID: <234651.c1567498611@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1567498611
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking time reviewing this!

> I'm concerned about the increasing complexity, while the goal can be achieved through simplification instead: removing the python-specific level of overriding and turning it into an "overlay" on the `mkDerivation` arguments instead.

The idea to shift workflow-specific overlays sounds neat, and that could also be friendlier when packaging multi-language projects. Nevertheless, there are some issue on the way to the switch:

1.  Current builders rely more or less on arguments they won't pass into `mkDerivation` attribute set.
    Developers would need to change the way they handle the arguments / attributes, either by passing them directly or through `passthru`. The `impl` input argument of the proposed function is essentially an overlay that allows passing not-to-pass-to-mkDerivation arguments through the `previous` set.

3.  Current attempt to try to implement a builder that supports the `(finalAttrs: { })` through an overlay passing to `.overrideAttrs`, such as #194475, discards the set pattern of input arguments (`{ a, b ? "some default", ... }@args`) completely and degenerate it into `previousAttrs`.
    It is a pity, since the set patterns itself serves as an interface of the builder, providing information about the expected input arguments to both and the Nix interpreter and people reading the Nix expression.
    The solution would be rather simple -- replace the `previousAttrs` with the set pattern, and then the remaining issue will be point 1.

Overall, the goal of the proposed function is to add `(finalAttrs: { })` input support with minimum changes to the existing expressions, and raise the discussion about general approaches to bring such supports to builders.
