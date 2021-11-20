From: "diefans" <diefans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio seems to be disabled by default in Tor Browser
Date: Sat, 20 Nov 2021 23:53:08 +0000
Message-ID: <93316.c974728268@nixpkgs.nixlore.dev>
In-Reply-To: <93316@nixpkgs.nixlore.dev>
References: <93316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93316#issuecomment-974728268
X-GitHub-Login: diefans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... it seems that the overlay does not affect `stdenv.mkDerivation` of the original package.

This part of `buildCommand` is not contained in the generated file:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix#L309-L313
```
    ${optionalString pulseaudioSupport ''
      # Figure out some envvars for pulseaudio
      : "\''${PULSE_SERVER:=\$XDG_RUNTIME_DIR/pulse/native}"
      : "\''${PULSE_COOKIE:=\$XDG_CONFIG_HOME/pulse/cookie}"
    ''}
```

@dukc since I am quite a novice with nixos, any hint is welcome....
