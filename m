From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Fri, 17 Dec 2021 12:40:47 +0000
Message-ID: <126769.c996692578@nixpkgs.nixlore.dev>
In-Reply-To: <126769@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#issuecomment-996692578
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add location information to the given modules using unsafeGetAttrPos. I think this can be moved into eval-config.nix, or even lib.evalModules, without problems

`evalModules` reinvokes itself indirectly and this would cause the wrapping to duplicate. The wrapping should only be done once, so the natural way to do it is to shift the responsibility to the caller and giving them a helper function.
The alternative, to put a facade around `evalModules` doesn't seem like a good choice to me, because it seems that the only the caller knows which modules might have come from where.

It seems best to write a helper function `lib.modules.setDefaultModuleLocation` (or something) that can be used by `eval-config.nix` and such.

> add vm and vmWithBootLoader configurations. I think this can be moved to eval-config.nix, which has the upside of also deduplicating the code in nixos/default.nix.

See #151082.
