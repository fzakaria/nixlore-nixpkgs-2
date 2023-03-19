From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ultima Underworld: The Stygian Abyss
Date: Sun, 19 Mar 2023 02:52:19 +0000
Message-ID: <219129.c1475080359@nixpkgs.nixlore.dev>
In-Reply-To: <219129@nixpkgs.nixlore.dev>
References: <219129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219129#issuecomment-1475080359
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and bought this game on GOG (it was in the wishlist anyway :)), and installed/ran it from Lutris. Both I & II ran just fine for me, I don't see a problem here that would warrant a package. Could you provide more details as to what wasn't working?

Recommendations:
- You can use `innoextract` on GOG installers instead of `wine`
- Put this in place of `lutris` in your Nix config if dosbox games aren't launching due to the opusfile error:
```nix
(lutris.override {
  extraPkgs = pkgs: [ opusfile SDL2_net ]; # fix dosbox
})
```
