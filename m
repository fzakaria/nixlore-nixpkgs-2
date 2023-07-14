From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 14 Jul 2023 15:11:46 +0000
Message-ID: <234651.c1636004571@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1636004571
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% sure I follow, but iirc we've made it possible to _override_ `overrideAttrs` via `passthru`, if you really *really* have to. I hope that's not what you need. It probably isn't what you need, and you probably shouldn't use it because it's more surprising, but now you know.

> The effects of `toPythonModule` survive through `overrideAttrs` as it is implemented through `overrideAttrs`, and is applied prior to the "disabled logic".

This is a puzzling sentence. Maybe it's because I don't really have the patience today, but it wouldn't need to be said if `overridePythonAttrs` were just `overrideAttrs`, so I do still think that `overridePythonAttrs` should be removed at some point, just so that everyone's head doesn't explode when they have to deal with python overriding.
