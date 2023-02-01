From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib/licenses: default is too permissive
Date: Wed, 01 Feb 2023 01:41:53 +0000
Message-ID: <209364.c1411323673@nixpkgs.nixlore.dev>
In-Reply-To: <209364@nixpkgs.nixlore.dev>
References: <209364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209364#issuecomment-1411323673
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so I think there are two licenses to consider here: the derivation (of which all within nixpkgs are mit licenced), and the consumed source. `meta.licence` tracks the latter, and says nothing about the licencing of the derivation itself. as such, nixpkgs can and does very much contain unfree and "all rights reserved" derivations, since the packaging instructions are not covered under the source license.

that said, any solution must not mislabel `runCommand` derivations without a source licence as "all rights reserved".

maybe tagging the licence at the fod level would make for a better ux? then we can eschew with the question of "is the derivation free" and correctly apply the copyright to the actual copyrighted artefact. note, this can be done by saying every fod must have a licence, or any fod without a licence is unfree.
