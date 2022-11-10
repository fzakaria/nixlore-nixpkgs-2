From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 09:58:27 +0000
Message-ID: <200475.c1310036924@nixpkgs.nixlore.dev>
In-Reply-To: <200475@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#issuecomment-1310036924
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! Thank you for the PR! First let me thank you for your work on `buildNpmPackage`, it looks amazing and quite handy.

But at the risk of being a joy killer, is this what we want for `jellyfin-web`? I think `buildNpmPackage` is amazing for rapid packaging, and in the case where `node2nix` isn't feasible. The reason I think that we still want to use `node2nix` is for transparency / auditability: doing `nix path-info -r --derivation` on `jellyfin-web` with `node2nix` does tell you which NPM packages are used, and you can automatically audit if some of them have CVEs (with [vulnix](https://github.com/flyingcircusio/vulnix) for example). Having a FOD makes us lose that property, unfortunately.

I do love the amount of deletion, but since a lot of lines are generated code, I wouldn't consider them a maintenance burden or technical debt. The `web.nix` and `web-update.sh` files seem quite simple to me.

What are you thoughts on this?

On a lighter note, just the fact that you managed to package the `jellyfin-web` that quickly is a feat in my opinion, congrats!
