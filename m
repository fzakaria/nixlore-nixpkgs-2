From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `inherit (*xorg) *`'s
Date: Sat, 03 Dec 2022 18:49:53 +0000
Message-ID: <195874.c1336217588@nixpkgs.nixlore.dev>
In-Reply-To: <195874@nixpkgs.nixlore.dev>
References: <195874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195874#issuecomment-1336217588
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, though I don't fully why we we need to keep it. I'd just make `xorg = pkgs;`; that way if anyone who depends on `xorg.somelib`, it'd still work because somelib would now be in `pkgs`.

It's not like that set changes much though, so we could also keep it and inherit its attrs without too much maintenance overhead.
