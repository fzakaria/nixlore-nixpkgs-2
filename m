From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.22.11 -> 0.23.2
Date: Sun, 24 Oct 2021 18:50:25 +0000
Message-ID: <142755.c950375035@nixpkgs.nixlore.dev>
In-Reply-To: <142755@nixpkgs.nixlore.dev>
References: <142755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142755#issuecomment-950375035
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release has pipewire support on board, I think we should enable it if pipewire is enabled (or even by default?).

This is my current overlay for mpd, which enables it:
```nix
pkgs.mpd.overrideAttrs (
  old: {
    version = "0.23-git";
    src = builtins.fetchGit {
      url = "https://github.com/MusicPlayerDaemon/MPD";
      ref = "master";
      rev = "6f595e9abba405d086d58576eba43342bcf1a2b0";
    };
    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.fmt ];
    buildInputs = old.buildInputs ++ [ pkgs.pipewire ];
    mesonFlags = old.mesonFlags ++ [ "-Dpipewire=enabled" ];
  }
)

```
