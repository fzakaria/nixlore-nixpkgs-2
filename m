From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eukleides: (How) is mktexlsr(.pl) in texlive supposed to be invoked?
Date: Fri, 07 May 2021 23:31:25 +0000
Message-ID: <122118.c834861111@nixpkgs.nixlore.dev>
In-Reply-To: <122118@nixpkgs.nixlore.dev>
References: <122118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122118#issuecomment-834861111
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are using `texlive.combine`, the mktexlsr will be called from
https://github.com/NixOS/nixpkgs/blob/c397682663b586529838794c87ce0293cff8eda4/pkgs/tools/typesetting/tex/texlive/combine.nix#L201
https://github.com/NixOS/nixpkgs/blob/c397682663b586529838794c87ce0293cff8eda4/pkgs/tools/typesetting/tex/texlive/combine.nix#L211
For that you would need to add `eukleides.passthru.tlType`.

Regarding the build of the package itself, it should be fine to patch it to bypass mktexlsr or let it run by adding `texlive-scripts` to
https://github.com/NixOS/nixpkgs/blob/31c1a6613354ecb774e28f80dfcdbbd1e0eba51c/pkgs/top-level/all-packages.nix#L29534

cc @peti as maintainer
