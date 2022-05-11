From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Wed, 11 May 2022 18:19:59 +0000
Message-ID: <171863.c1124146080@nixpkgs.nixlore.dev>
In-Reply-To: <171863@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#issuecomment-1124146080
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally override is used to override `arguments` (function call parameters). overrideAttrs is used to override `attributes` (defined inside the derivation). Since it seems like here the `attributes` are changed, `overrideAttrs` _seems_ like the right choice. Not sure how `mkNodeDerivation` (or whatever) looks like though, it might have a different definition. AFAICT the `broken` attribute at least still works even when using `override`.

It may be that `override` can also be used to do the same thing as `overrideAttrs`, but with some extra/changed behaviour.
