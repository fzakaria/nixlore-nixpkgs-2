From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix / update pulseview and libsigrok
Date: Tue, 03 May 2022 13:15:51 +0000
Message-ID: <171380.rc863760756@nixpkgs.nixlore.dev>
In-Reply-To: <171380.rc863744901@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev> <171380.rc863744901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380#discussion_r863760756
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -235,6 +235,8 @@ let
>          };
>        } ../hooks/qmake-hook.sh;
>  
> +      inherit stdenv;

Hm, I thought we were already in a package set here, not a derivation  ... are you sure that `passthru` would help?

In fact, if I naively just push it into `passthru.stdenv`:

```
error: attribute 'stdenv' missing

       at /home/code/nixpkgs/pkgs/top-level/all-packages.nix:29040:29:

        29039|   pulseview = libsForQt514.callPackage ../applications/science/electronics/pulseview {
        29040|     boost = boost.override { inherit (libsForQt514) stdenv; };
             |                             ^
        29041|   };
```
