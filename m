From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anonymous NixOS modules (e.g. from flakes) cannot be disabled
Date: Fri, 26 Mar 2021 09:59:59 +0000
Message-ID: <114131.c808086652@nixpkgs.nixlore.dev>
In-Reply-To: <114131@nixpkgs.nixlore.dev>
References: <114131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114131#issuecomment-808086652
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can still override modules by path, but you must rely on the file system structure of the flakes. The store dir of an input flake `foo` is "${foo}".

The modules aren't necessarily anonymous functions. They can be attrsets, functions or functors (i.e. attrsets containing an attr `__functor = self: f` for some function `f`). Functions and functors are treated equally, but functors could carry metadata like a module key. One could e.g. derive the key from an attribute path of a module, but `lib.evalModules` would have to be adapted to make use of this information.
