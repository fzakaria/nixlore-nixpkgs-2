From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow setting `gnome-keyring` components
Date: Thu, 09 Jul 2026 15:21:05 +0000
Message-ID: <166887.c4926719562@nixpkgs.nixlore.dev>
In-Reply-To: <166887@nixpkgs.nixlore.dev>
References: <166887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166887#issuecomment-4926719562
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note this option is available for home manager. See:

<https://github.com/nix-community/home-manager/blob/release-26.05/modules/services/gnome-keyring.nix#L21>

That might hold some clues for a nixos level implementation.

In the meantime, I use the following overlay:
```nix
 self: super: {
  gnome-keyring = super.gnome-keyring.overrideAttrs (old: {
    mesonFlags =
      old.mesonFlags
      ++ [
        "-Dssh-agent=false"
      ];
  });
}
```
