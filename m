From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify, can't override nss
Date: Sat, 22 Apr 2023 02:21:14 +0000
Message-ID: <227449.c1518474534@nixpkgs.nixlore.dev>
In-Reply-To: <227449@nixpkgs.nixlore.dev>
References: <227449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227449#issuecomment-1518474534
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@materusPL in the meantime, overriding `callPackage` seems to be a workaround. I'm using the following to override `deviceScaleFactor`:

```nix
pkgs.spotify.override {
  callPackage = p: attrs: pkgs.callPackage p (attrs // { deviceScaleFactor = 2.0; });
}
```
