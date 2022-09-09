From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: testVersion: no one follows the manual :(
Date: Fri, 09 Sep 2022 16:40:27 +0000
Message-ID: <190524.c1242208182@nixpkgs.nixlore.dev>
In-Reply-To: <190524@nixpkgs.nixlore.dev>
References: <190524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190524#issuecomment-1242208182
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make the example from the manual work, you have to add:

```
{ testers, ... }:
let
  inherit (testers) testVersion;
in
stdenv.mkDerivation rec {
...
```

which adds 3 lines instead of `testers.`

i think it is more readable, idiomatic and elegant, but also clutters the derivation... so the version used in nixpkgs seems to be pragmatic.

i suggest we update the manual to reflect nixpkgs. do you agree?

we should have a general decision for ONE style. inherit vs `testers.`
