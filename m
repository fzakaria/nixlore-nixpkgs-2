From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image_optim: remove unused output binaries
Date: Sun, 06 Oct 2024 07:12:07 +0000
Message-ID: <216199.c2395325479@nixpkgs.nixlore.dev>
In-Reply-To: <216199@nixpkgs.nixlore.dev>
References: <216199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216199#issuecomment-2395325479
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the idea of [image_optim_pack](https://rubygems.org/gems/image_optim_pack) is well meaning, but it does not sit best with using Nix to provide those same binaries. Instead, assuming the use of a `Gemfile`, and assuming also that removing `image_optim_pack` entirely is not an option, I would personally try to exclude `image_optim_pack` from the bundle when running in Nix, e.g. with `unless ENV.key?("IN_NIX_SHELL")`.

As for making a contribution to `defaultGemConfig`, it may be better to add those binaries to the `image_optim` gem’s `buildInputs`. WDYT?
