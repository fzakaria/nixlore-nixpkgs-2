From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Tue, 13 Feb 2024 19:01:19 +0000
Message-ID: <254405.c1942198255@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1942198255
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out; I wish to throw my computer into the sea. The remote flake registry should be removed imo or at least not used in lock file updates. https://github.com/NixOS/nix/issues/7422

I've now found the previous attempt at this pr, which had a lot more respect for wrongly written flakes that use the registry for their inputs, a use case which should not be allowed imo. https://github.com/NixOS/nixpkgs/pull/197424

Fortunately the default template is here, so I'll send a pr to stop doing bad things in there at least: https://github.com/NixOS/templates/blob/master/trivial/flake.nix

But this needs to be fixed in nix flake update to issue a warning at least. Putting it at nixos in the system registry like the previous pr does is not an acceptable solution as it makes "get random packages" invocations different on NixOS; it's `<nixos>` all over again.
