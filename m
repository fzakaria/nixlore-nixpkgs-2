From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 11:29:49 +0000
Message-ID: <216855.c1435648015@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#issuecomment-1435648015
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would argue the latter is far more important, but that's just me. I think this could be avoided by doing jar ? nil and doing some logic in the let/in block instead of in the arguments.

Feel free to open a PR them.

> It might be less pretty, but I do think maintaining the expected functionality of overrideAttrs is quite important.

But `overrideAttrs` is already broken for things like `src` and `version`: if someone sets only `version` and don't override `src`, the same issue you described occurs, and this is valid for any derivation that is not using `mkDerivation` new format (that AFAIR were still in probation phase).
