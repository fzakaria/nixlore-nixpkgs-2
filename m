From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Apprainbarf: init at 1.4
Date: Fri, 21 Aug 2020 00:20:42 +0000
Message-ID: <95872.r472066868@nixpkgs.nixlore.dev>
In-Reply-To: <95872@nixpkgs.nixlore.dev>
References: <95872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95872#pullrequestreview-472066868
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To make `rainbarf` run on darwin:
```nix
    nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin shortenPerlShebang;
    postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
      shortenPerlShebang $out/bin/rainbarf
    '';
```
