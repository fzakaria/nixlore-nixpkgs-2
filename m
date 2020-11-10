From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: init at 1.1.0
Date: Tue, 10 Nov 2020 07:06:02 +0000
Message-ID: <96685.c724508313@nixpkgs.nixlore.dev>
In-Reply-To: <96685@nixpkgs.nixlore.dev>
References: <96685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96685#issuecomment-724508313
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjanse I would probably expose themes as something similar to:

```
spotify.theme.spiced
```

implementation being something like:
```
let
  spotify = mkDerivation {
    ...
    passthru = {
       theme = {
         spice = spotify.overide { spotify-unwrapped = spotify-spiced; }
       };
    };
in spotify
```
