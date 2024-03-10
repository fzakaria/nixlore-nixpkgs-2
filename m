From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastfetch: (darwin) wrong icon, colors, and macOS version are shown
Date: Sun, 10 Mar 2024 01:06:00 +0000
Message-ID: <253545.c1987030090@nixpkgs.nixlore.dev>
In-Reply-To: <253545@nixpkgs.nixlore.dev>
References: <253545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253545#issuecomment-1987030090
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's normal: we support macOS 10.12+ (or 10.13+, probably next year) on x86_64, and consequently fastfetch [should report 10.16 for compatibility reasons](https://eclecticlight.co/2020/08/13/macos-version-numbering-isnt-so-simple/).

https://github.com/NixOS/nixpkgs/blob/187a4d6ffc74a65cb55891a2d011fb9aacb4f6ec/lib/systems/default.nix#L228-L233

If the question mark really bothers you, do `SYSTEM_VERSION_COMPAT=0 fastfetch`, or drop support for macOS 10.{12-15} with something like

```nix
  (fastfetch.overrideAttrs {
    preBuild = lib.optionalString stdenv.isDarwin ''
      export MACOSX_DEPLOYMENT_TARGET=11.0
    '';
  })
```
