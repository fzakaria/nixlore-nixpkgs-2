From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal 1.8.0 crashing (under Sway?)
Date: Thu, 22 Oct 2020 00:20:18 +0000
Message-ID: <101297.c714042665@nixpkgs.nixlore.dev>
In-Reply-To: <101297@nixpkgs.nixlore.dev>
References: <101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101297#issuecomment-714042665
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can have debug symbols by merging something like this into your config:

```nix
{
  environment.systemPackages = [
    pkgs.xdg-desktop-portal # install debug symbols globally for gdb to find
  ];
  environment.enableDebugInfo = true;
  nixpkgs.overlays = [
    (final: prev: {
      xdg-desktop-portal = prev.enableDebugging prev.xdg-desktop-portal;
    })
  ];
}
```
