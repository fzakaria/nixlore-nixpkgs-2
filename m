From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] Misc static improvements (mainly ocaml and a regression linked to b0b5ef7286dca098f40f5075175105c3c0dfbe05)
Date: Thu, 12 Aug 2021 02:09:59 +0000
Message-ID: <133008.c897291814@nixpkgs.nixlore.dev>
In-Reply-To: <133008@nixpkgs.nixlore.dev>
References: <133008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133008#issuecomment-897291814
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like where are you are going with this :). Two things, and then it's good

1. You should fix `dontAddStaticConfigureFlags` by instead making the stdenv adapter also override the definition `overrideAttrs`. The problem is `overrideAttrs` closes over the old `mkDerivation`. I don't like seeing new stuff in `setup.sh` because that file has a terrible history of only growing more complex, never shrinking.

2. `ocamlFixPackage` `ocamlStaticAdapter` barely do anything now, can you just kill them off entirely? I want to get rid of the stdenv adapter completely and you've already done the hard underlying work of getting us closer :).
