From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Fri, 23 Jun 2023 18:59:54 +0000
Message-ID: <238739.c1604732295@nixpkgs.nixlore.dev>
In-Reply-To: <238739@nixpkgs.nixlore.dev>
References: <238739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739#issuecomment-1604732295
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it with some care. On my machine, concatenating the licenses adds some 10% time to the evaluation of `scheme-full`, which is already quite slow (3.5s).

I think the benefits do not justify the cost after all – once each package has its license, Nix will block the evaluation if there are unfree packages (which will become possible if/when we add tlcontrib to the repository). So lifting the licenses up to the combined outputs seems unnecessary.
