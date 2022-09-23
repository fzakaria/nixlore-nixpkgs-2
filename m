From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Fri, 23 Sep 2022 18:47:35 +0000
Message-ID: <192086.c1256553486@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1256553486
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like the idea of providing such an option, but I don't think we should change the default. There's a lot of third-party code out there which may rely on the current behavior.

I suggest something along the lines of this (one or more):
- Introduce a `--wrapper-directory`/`--no-wrapper-directory` parameter, default to the old behavior
- Introduce a `pkgs.makeWrapper.override { wrapperDirectory = true; }` to specify the default CLI parameter, defaults to `false`
- Introduce a new `pkgs.makeWrapperV2` with a changed default and alias `makeWrapper = makeWrapperV1`. Deprecate `pkgs.makeWrapper` after the next release.
- Same thing but with bash functions: Introduce `makeWrapperV2()`, alias `makeWrapper` to `makeWrapperV1()` and deprecate `makeWrapper` after the next release.
