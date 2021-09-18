From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3-dmenu-desktop no longer works
Date: Sat, 18 Sep 2021 23:57:28 +0000
Message-ID: <110852.c922390505@nixpkgs.nixlore.dev>
In-Reply-To: <110852@nixpkgs.nixlore.dev>
References: <110852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110852#issuecomment-922390505
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also got tired of using an old version of i3 so for now I've put this in my overrides to patch `i3-dmenu-desktop`:
```nix
{
  i3 = super.i3.overrideDerivation (oldAttrs: {
    postInstall = oldAttrs.postInstall + ''
      ${pkgs.ed}/bin/ed $out/bin/i3-dmenu-desktop << EOF
      /follow_fast => 1
      s/^/# /
      wq
      EOF
    '';
  });
}
```
