From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Thu, 05 May 2022 23:22:58 +0000
Message-ID: <119942.c1119133966@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1119133966
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314

> The need seems to only be for tests/passthru to depend on the output, so I would like to narrow access to the output in that way.

An early motivating example was allowing `src` to depend on the output version, such that overriding the version also updates `src` (this requires overriding `src` as well to fix the `outputHash` but that's not hard). Restricting this feature to just `tests`/`passthru` is a significant restriction that would throw away most of the value of this change.
