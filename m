From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.quarto: add quarto dependency
Date: Mon, 13 Feb 2023 03:55:11 +0000
Message-ID: <215430.c1427300248@nixpkgs.nixlore.dev>
In-Reply-To: <215430@nixpkgs.nixlore.dev>
References: <215430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215430#issuecomment-1427300248
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best is probably to just apply a patch that puts the nix store path directly in the library, which would also prevent accidental side effects of the wrong quarto being picked up on the path during runtime. Looks like this line could be easily patched: https://github.com/quarto-dev/quarto-r/blob/befcbe0d7de66fe729f0b64b8991fe688c2d6d67/R/quarto.R#L20
