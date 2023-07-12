From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-plan-bounds: Unbreak, add myself as maintainer
Date: Wed, 12 Jul 2023 12:57:01 +0000
Message-ID: <242609.c1632482155@nixpkgs.nixlore.dev>
In-Reply-To: <242609@nixpkgs.nixlore.dev>
References: <242609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242609#issuecomment-1632482155
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can pick new revision early like this or, of course, wait for the next hackage bump.

```nix
overrideCabal (drv: {
  revision = assert drv.revision == "1"; "2";
  editedCabalFile = "sha256-…";
})
```
