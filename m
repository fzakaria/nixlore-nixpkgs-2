From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 16:47:33 +0000
Message-ID: <124866.c850863180@nixpkgs.nixlore.dev>
In-Reply-To: <124866@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#issuecomment-850863180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So to summarize, what's missing is the inverse transformation, to be applied to `self` and `self.inputs.*`. That way a flake author can truly think in one `system` at a time.
> This allows removal of the `legacyPackages` special casing, thereby not hindering one of the goals of the larger flakes project, which is to simplify Nixpkgs to a cacheable attrset. Users can `let pkgs = nixpkgs.legacyPackages` themselves, which, after the changes I've suggested, has the same effect, while making the path away from `legacyPackages` a bit more clear.

The `let pkgs = nixpkgs.legacyPackages.${system}; in` is too much typing to be honest. How does this make caching worse? . If you want multiple nixpkgs you can still do `otherNixpkgs.legacyPackags.${pkgs.system}` but this is a special case really. 
In the normal case there is just one nixpkgs version. I don't see any flakes that don't depend on nixpkgs and if you don't want to depend on nixpkgs than just use flake-utils.
