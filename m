From: "borkdude" <borkdude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Mon, 14 Dec 2020 11:33:46 +0000
Message-ID: <105815.c744380314@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-744380314
X-GitHub-Login: borkdude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stevana Note that this is not entirely GraalVM's fault. 

clj-kondo and babashka depend on a specific library which is pinned to a GraalVM version to work around a Java 11 problem in Clojure's Reflector class.

https://github.com/borkdude/clj-reflector-graal-java11-fix

This causes the main incompatibility problem with other GraalVM versions.
