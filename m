From: "youyoumu" <youyoumu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Fri, 12 Dec 2025 15:39:10 +0000
Message-ID: <149812.c3647060694@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-3647060694
X-GitHub-Login: youyoumu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All my QT apps are crashing because of this. This is the workaround that I use for now
```nix
  # https://github.com/NixOS/nixpkgs/issues/149812
  environment.extraInit = ''
    export XDG_DATA_DIRS="$XDG_DATA_DIRS:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  '';
```
