From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium stable 84.0.4147.125 crashes on startup
Date: Thu, 13 Aug 2020 16:16:27 +0000
Message-ID: <95319.c673571543@nixpkgs.nixlore.dev>
In-Reply-To: <95319@nixpkgs.nixlore.dev>
References: <95319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95319#issuecomment-673571543
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I recently switched to using flakes, and if I understand it correctly I'm using my own fork of nixpkgs, and everything else on default. At the moment my fork is just master + #95019 . I started getting this chromium problem because of updating from 593ec809b9f616f2f0dddc2765a96993c0cb8f0f + that PR to 6fffd50623b6d6e707bbe3dd83be498a0963946a + that PR.

```
{
  inputs = {
    nixpkgs.url = github:SFrijters/nixpkgs/falazure;
  };

  outputs = { nixpkgs, nix, self, ... }@inputs: {
    nixosConfigurations.falazure = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules =
        [ (import ./configuration.nix) ];
      specialArgs = { inherit inputs; };
    };
  };
}
```
