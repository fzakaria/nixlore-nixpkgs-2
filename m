From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage layers are 2x too big
Date: Wed, 06 Jan 2021 04:46:01 +0000
Message-ID: <94636.c755075031@nixpkgs.nixlore.dev>
In-Reply-To: <94636@nixpkgs.nixlore.dev>
References: <94636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-755075031
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I have stopped using either `buildImage` (that builds stuff twice too large) or `buildLayeredImage` (that has *totally* useless layering whenever there are more than ~100 layers).

Instead, I ended writing my own script (in Gerbil Scheme) that uses `nix` deterministically on top of `docker build`, what more using `cachix` so it will include my packages without rebuilding them inside docker: https://github.com/fare/gerbil-utils/blob/master/scripts/make-docker-image.ss
