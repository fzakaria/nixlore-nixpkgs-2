From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 15:10:21 +0000
Message-ID: <124866.c850848921@nixpkgs.nixlore.dev>
In-Reply-To: <124866@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#issuecomment-850848921
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to summarize, what's missing is the inverse transformation, to be applied to `self` and `self.inputs.*`. That way a flake author can truly think in one `system` at a time.
This allows removal of the `legacyPackages` special casing, thereby not hindering one of the goals of the larger flakes project, which is to simplify Nixpkgs to a cacheable attrset. Users can `let pkgs = nixpkgs.legacyPackages` themselves, which, after the changes I've suggested, has the same effect, while making the path away from `legacyPackages` a bit more clear.
