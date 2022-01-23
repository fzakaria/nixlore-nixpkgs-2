From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lispPackages: Just use CL_SOURCE_REGISTRY, not both CL_SOURCE_REGISTRY and asdf:initialize-source-registry
Date: Sun, 23 Jan 2022 12:21:59 +0000
Message-ID: <154939.c1019473910@nixpkgs.nixlore.dev>
In-Reply-To: <154939@nixpkgs.nixlore.dev>
References: <154939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154939#issuecomment-1019473910
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Threw together a thing using CL_SOURCE_REGISTRY exclusively; it's currently experimental-grade, but it builds everything in quicklisp-to-nix-systems.txt except cl-async-base and its dependents (investigation still needed), and 72% of nixpkgs as a whole.

`cl-async-base` unfortunately exists in `cl-async.asd`, so probably in your case ASDF tries to load `cl-async-base` without first loading `cl-async` in order to discover the definitions from `cl-async.asd` - something like that. There aren't many systems like that in QL (156 out of 4308, mostly `${foo}-test`), but ASDF permits it.
