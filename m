From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeOverridable: Inject nonOverriddenArgs
Date: Tue, 07 Dec 2021 17:46:30 +0000
Message-ID: <148355.c988141374@nixpkgs.nixlore.dev>
In-Reply-To: <148355@nixpkgs.nixlore.dev>
References: <148355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148355#issuecomment-988141374
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually already possible without this PR!

```
nix-repl> lib.functionArgs polybar.override                                                                 
{ alsa-lib = false; alsaSupport = true; cairo = false; cmake = false; config = false; curl = false; fetchFromGitHub = false; githubSupport = true; i3 = false; i3-gaps = false; i3GapsSupport = true; i3Support = true; iwSupport = true; jsoncpp = false; lib = false; libXdmcp = false; libmpdclient = false; libnl = false; libpthreadstubs = false; libpulseaudio = false; libxcb = false; makeWrapper = false; mpdSupport = true; nlSupport = true; pcre = false; pkg-config = false; pulseSupport = true; python3 = false; python3Packages = false; removeReferencesTo = false; stdenv = false; wirelesstools = false; xcbproto = false; xcbutil = false; xcbutilcursor = false; xcbutilimage = false; xcbutilrenderutil = false; xcbutilwm = false; xcbutilxrm = false; }

nix-repl> lib.attrNames (lib.filterAttrs (arg: hasDefault: hasDefault) (lib.functionArgs polybar.override))
[ "alsaSupport" "githubSupport" "i3GapsSupport" "i3Support" "iwSupport" "mpdSupport" "nlSupport" "pulseSupport" ]
```

Support for this was introduced in https://github.com/nixos/nixpkgs/commit/d54bdf5504cfe43937e4cfc1f3e03ad621f74b87
