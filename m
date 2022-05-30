From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add withDefaultFonts argument
Date: Mon, 30 May 2022 11:42:48 +0000
Message-ID: <174950.c1141054828@nixpkgs.nixlore.dev>
In-Reply-To: <174950@nixpkgs.nixlore.dev>
References: <174950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174950#issuecomment-1141054828
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been thinking for a while that we have `overrideAttrs`, `override` but why not `wrap`, as a method of all packages? The only way I've ever seen to make a wrapper has been `runCommand "foo" {buildInputs = [makeWrapper];} "wrapProgram foo --set PATH ..."`, which I'm getting tired of typing, as it also makes code less readable. Are there other ways of making a wrapper, than `makeWrapper` + `runCommand` right now in Nix?

The reason that we have `overrideAttrs` and `override` as attribute functions (**not** methods) on packages is that they have to capture closure from the builder function.  For wrapping, there is no such closure capture requirement, so it would be more idiomatic for it to be a top-level function.  I'm not convinced such a generic function makes sense though, because my instinct is that every wrapper is different.

The `runCommand` and `makeWrapper` approach is probably the way to go.  In this case, it would be for a generic function, so you'd only have to type it once and it could be used many times.
