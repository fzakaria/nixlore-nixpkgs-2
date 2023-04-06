From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: set QT_QPA_PLATFORM=xcb
Date: Thu, 06 Apr 2023 13:28:46 +0000
Message-ID: <224969.c1499066569@nixpkgs.nixlore.dev>
In-Reply-To: <224969@nixpkgs.nixlore.dev>
References: <224969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224969#issuecomment-1499066569
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't experience any slowdown or crash on wayland. I don't think that this should be set by default.

How would I make it optional, without having to re-compile FreeCAD when rebuilding my system? It's being set in quite a lot of packages, e.g.:

-pkgs/applications/networking/instant-messengers/teamspeak/client.nix
-pkgs/applications/networking/instant-messengers/jami/default.nix
-pkgs/applications/networking/remote/x2goclient/default.nix

Just to name a few from grepping nixpkgs for that option. @Tungsten842 do you experience any drawback when setting it? You can temporarily test it with `env QT_QPA_PLATFORM=xcb DISPLAY=:0 freecad`

I tried to work around the issue by using overrideAttrs in my system configuration like so: 
```nix
      (freecad.overrideAttrs
        (old: {
          qtWrapperArgs = [
            "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
            "--prefix PATH : ${libredwg}/bin"
            "--set QT_QPA_PLATFORM xcb"
          ];
        }))
```
But that results in a very slow build, as FreeCAD is being compiled instead of being fetched from cache.nixos.org
