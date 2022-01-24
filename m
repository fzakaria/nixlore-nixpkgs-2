From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib and pkgs.lib loose sync when trying to overlay lib
Date: Mon, 24 Jan 2022 22:23:43 +0000
Message-ID: <156312.c1020608951@nixpkgs.nixlore.dev>
In-Reply-To: <156312@nixpkgs.nixlore.dev>
References: <156312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156312#issuecomment-1020608951
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if simple solution would be to not depend on `lib.licenses` and `lib.platforms` in `check-meta.nix` :slightly_smiling_face: .

@roberth , ~~I would expect recursion only in case if overlay overrides something used to lookup and combine overlays. Otherwise it should be able to traverse to original "bootstrap" attrset through all `//`.~~
