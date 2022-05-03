From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix / update pulseview and libsigrok
Date: Tue, 03 May 2022 22:44:12 +0000
Message-ID: <171380.rc864313119@nixpkgs.nixlore.dev>
In-Reply-To: <171380.rc863744901@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev> <171380.rc863744901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380#discussion_r864313119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -235,6 +235,8 @@ let
>          };
>        } ../hooks/qmake-hook.sh;
>  
> +      inherit stdenv;

Every derivation also re-exposes its `stdenv`, so another solution could be e.g. `libsForQt514.qtbase.stdenv`. Would be nice to investigate the cause of the rebuild, though, before deciding on an implementation.
