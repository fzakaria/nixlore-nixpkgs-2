From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Thu, 04 May 2023 14:15:40 +0000
Message-ID: <156533.c1534862842@nixpkgs.nixlore.dev>
In-Reply-To: <156533@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#issuecomment-1534862842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR reinterprets parts of the option tree based on information of explicitly declared options.
This could be generalized to not just the improvement of attrsets in the option tree, but also plain functions in the option tree.
Specifically, we could perhaps make the `optionType` itself responsible for interpreting the subexpressions of `options` for the purpose of static merging.

I call it static merging for two reasons:
 - It generalizes type merging. Note that types are static information. (generally! You can easily do a dependent type, but this is meant to be descriptive, not prescriptive use of the term)
 - It is static and can be used for declaring nested docs (e.g. docs in a submodule). This sets it apart from the `config` part, which is dynamic and not queried for docs.

Motivating example: https://github.com/hercules-ci/flake-parts/issues/142
