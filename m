From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: publish sbom of rust dependencies
Date: Tue, 14 Feb 2023 21:48:28 +0000
Message-ID: <216355.c1430420720@nixpkgs.nixlore.dev>
In-Reply-To: <216355@nixpkgs.nixlore.dev>
References: <216355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216355#issuecomment-1430420720
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think buildRustPackage is the right place for this, as not all Rust packages use it (and nor should they).

What about a function that could be applied to any package, and would expose any metadata needing to generate an SBOM?  It could be extended as more types of metadata are supported.  I think you'd need to do it that way eventually _anyway_, to support packages that don't use language-specific builders, so we might as well do it that way from the start.  I don't see that it'd be much more complicated — as packages tend to use the same underlying mechanisms to handle cargo dependencies whether they use `buildRustPackage` or not.
