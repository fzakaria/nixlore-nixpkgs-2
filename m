From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pidgin` does not like `plugins` override via overlays
Date: Mon, 23 May 2022 18:40:40 +0000
Message-ID: <162061.c1135014987@nixpkgs.nixlore.dev>
In-Reply-To: <162061@nixpkgs.nixlore.dev>
References: <162061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162061#issuecomment-1135014987
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, I also ran into this using the old-style `packageOverrides`.  For anyone else who runs into this before an fix is merged, a simple workaround is to name your overridden package pidgin-with-plugins while still overriding the pidgin package. in the original example in this issue:

```
$ nix build --impure --expr 'with import ./. { overlays = [(final: prev: { pidgin-with-plugins = prev.pidgin.override ({ plugins = [prev.pidgin-window-merge]; }); })]; }; pidgin-with-plugins'
```

Or what I actually have in my .nixpkgs/config.nix:
```
{
  ...
  packageOverrides = pkgs: rec {
    pidgin-with-plugins = pkgs.pidgin.override {
      plugins = [ pkgs.pidgin-otr pkgs.pidgin-osd pkgs.purple-hangouts pkgs.purple-googlechat ];
    };
}
```
