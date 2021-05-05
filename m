From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: provide wrapper with firefoxLibName
Date: Wed, 05 May 2021 03:19:46 +0000
Message-ID: <121596.c832387170@nixpkgs.nixlore.dev>
In-Reply-To: <121596@nixpkgs.nixlore.dev>
References: <121596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121596#issuecomment-832387170
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following code should creates a `firefox-bin` with addon. Its `about:policies` actually says the policy is loaded but `about:addons` is still empty.

shell.nix:
```nix
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell {
    nativeBuildInputs = [
      (
        pkgs.wrapFirefox pkgs.firefox-bin-unwrapped {
          pname = "firefox-bin";
          nixExtensions = [
            (pkgs.fetchFirefoxAddon {
              name = "ublock"; # Has to be unique!
              url = "https://addons.mozilla.org/firefox/downloads/file/3679754/ublock_origin-1.31.0-an+fx.xpi";
              sha256 = "1h768ljlh3pi23l27qp961v1hd0nbj2vasgy11bmcrlqp40zgvnr";
            })
          ];
        }
      )
    ];
  }
```
```
nix-shell --pure -I nixpkgs=. shell.nix
firefox -P test # Warning: Do create a new profile, or you will lose your installed addons.
```
This seems not to be the fault of this PR because `firefox` have the same symptom.
