From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Mon, 04 Oct 2021 23:27:55 +0000
Message-ID: <138343.c933932187@nixpkgs.nixlore.dev>
In-Reply-To: <138343@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#issuecomment-933932187
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a bit more subtle.

First, Nixpkgs do not follow the Guix way of "putting everything in a same file".

Bundling a bunch of related things in a same _file_ is not something very readable on Nix language (and arguably not in the Guix DSL either).

It is preferrable to put them in the same _directory_ instead. Something like this:

```nix
kotlin = callPackage ../development/compilers/default.nix {}; /* default.nix is optional */
kotlin-native = callPackage ../development/compilers/native.nix {};
``` 

Another argument for the separation of them in the two files is: `kotlin-native` is precompiled whereas `kotlin` is not. 

Therefore, they are handled a bit differently.
Sometimes precompiled programs need to be patched and post-processed in order to find libraries, configs etc.
On the other hand, locally compiled programs need a full compilation suite.

Also, while it is true that the Kotlin team releases both the source and the precompiled at the same time, it is not always the case in all scenarios.

Further, compiling from sources is not always free of failure. 
What if, for any reason, the source code does not compile in Nix but the precompiled does?
Binding them to a same file, even sharing common variables, can render both unusable whereas only one of them is indeed unusable.
