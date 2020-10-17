From: "lukebfox" <lukebfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv-with-scripts and wrapMpv are confusing
Date: Sat, 17 Oct 2020 00:13:58 +0000
Message-ID: <100771.c710705331@nixpkgs.nixlore.dev>
In-Reply-To: <100771@nixpkgs.nixlore.dev>
References: <100771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100771#issuecomment-710705331
X-GitHub-Login: lukebfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mpvScripts.mpris derivation depends on pkgs.mpv. When one makes an mpv overlay addings mpris as a script, nix fails when evaluating the reference to mpv in mpris' buildInputs. As mpris is only script with mpv dependency maybe it was missed in translation to new wrapper style? Should probably be mpv-unwrapped now.

Quickfix for those trying to use mpv with mpris.
```nix
self: super: {
  mpvScripts.mpris = super.mpvScripts.mpris.override {
    mpv = self.mpv-unwrapped;
  };
  mpv = super.wrapMpv super.mpv-unwrapped {
    scripts = [ self.mpvScripts.mpris ];
  };
}
```
