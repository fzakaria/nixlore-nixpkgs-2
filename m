From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 01:40:05 +0000
Message-ID: <244152.r1536119997@nixpkgs.nixlore.dev>
In-Reply-To: <244152@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#pullrequestreview-1536119997
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `chromium` is built from source and this isn't, they zero Nix code; there's really no benefit to having them be the same package.  @toon had [the right idea](https://github.com/NixOS/nixpkgs/pull/244152/files#r1267084736); rename this to `chromium-bin` and put an `if stdenv.hostPlatform.isDarwin then chromium-bin else ...` in `pkgs/top-level/all-packages.nix`.
