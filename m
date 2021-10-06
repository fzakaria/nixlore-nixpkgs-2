From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Wed, 06 Oct 2021 09:45:28 +0000
Message-ID: <122231.c935861443@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231#issuecomment-935861443
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seems to be there in 21.05?
> 
> lorri still breaks as far as I can see: https://github.com/nix-community/lorri/pull/71/checks?check_run_id=3812404819

From a quick look, lorri seems to use Carnix? Carnix doesn't use `buildRustPackage`, but `buildRusetCrate`, so an override needs to be added to

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default-crate-overrides.nix

for the `libc` crate.
