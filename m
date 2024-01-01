From: "jonathanlking" <jonathanlking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit fails to build locally on non-NixOS systems (single-user install) due to failing tests on master
Date: Mon, 01 Jan 2024 01:02:39 +0000
Message-ID: <96715.c1873080419@nixpkgs.nixlore.dev>
In-Reply-To: <96715@nixpkgs.nixlore.dev>
References: <96715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96715#issuecomment-1873080419
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might be running into this issue too (single-user install, Ubuntu).
From bisecting, it seems to be a regression since building with meson https://github.com/NixOS/nixpkgs/commit/3ca33e5ef4f8c3e24013905cf741330c9ace3a6c.

`nix build --rebuild github:NixOS/nixpkgs/nixos-23.05#p11-kit` works, but `nix build --rebuild github:NixOS/nixpkgs/nixos-23.11#p11-kit` _doesn't_.
