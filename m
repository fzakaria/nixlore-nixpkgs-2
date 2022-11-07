From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm-mobile-greeter: init at 2022-10-30
Date: Mon, 07 Nov 2022 14:03:29 +0000
Message-ID: <199154.c1305661701@nixpkgs.nixlore.dev>
In-Reply-To: <199154@nixpkgs.nixlore.dev>
References: <199154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199154#issuecomment-1305661701
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feedback applied and deployed/tested.

on the libhandy front: the rust library lightdm-mobile-greeter uses to bind libhandy supports libhandy 1.0+, so the work to update that should be doable without me touching any code outside the lightdm-mobile-greeter repo (good).

i tried swapping libhandy_0 for libhandy on the nix side and bumping the corresponding Cargo.toml dep: bindings are generated fine, but because of API differences the application needs some code changes in order to compile. figure it’ll take me a week or two to sort that out.

i don’t expect there’s much urgency to getting this PR mainlined into nixpkgs, so do as you see fit here. if this PR is still open when i get the new libhandy working i’ll amend it, if it’s been merged i’ll just open a new PR for the update.
