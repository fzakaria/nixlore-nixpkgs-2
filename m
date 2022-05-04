From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 04 May 2022 19:00:44 +0000
Message-ID: <119942.c1117697210@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1117697210
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked to @roberth about this -- I think this approach is too much of a sledge hammer. Allowing *any* input to `mkDerivation` to depend on the *output* of `mkDerivation` is very unstructured. The need seems to only be for tests/passthru to depend on the output, so I would like to narrow access to the output in that way.

There is a serious cost to creating more and fixed points and cycles every time we need something to depend on something else, and so I would urge caution. Really, we need to have a large conversation about refactoring Nixpkgs to be less rediculous, and stuff like this is but a bandaid in lieu of that conversation.
