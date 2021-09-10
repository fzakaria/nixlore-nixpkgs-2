From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableDebugging` does not work anymore: `error: attribute 'override' missing`
Date: Fri, 10 Sep 2021 23:11:42 +0000
Message-ID: <136756.c917264024@nixpkgs.nixlore.dev>
In-Reply-To: <136756@nixpkgs.nixlore.dev>
References: <136756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136756#issuecomment-917264024
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the issue is that `callPackage`/`makeOverridable` slaps the `.override` on `stdenv` *after* `stdenv.makeDerivation` is defined, closing over the old `stdenv`. In Smalltalk paralance, this would be an issue of insufficiently "late binding".
