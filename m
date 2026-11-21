From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature request] VLC add plugin support
Date: Sat, 21 Nov 2026 10:33:56 +0000
Message-ID: <150560.c7061323276@nixpkgs.nixlore.dev>
In-Reply-To: <150560@nixpkgs.nixlore.dev>
References: <150560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150560#issuecomment-7061323276
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it is coming. The example from @onny would almost work. The only difference is where the `vlc-bittorent` package is.

```nix
programs.vlc = {
  enable = true;
  plugins = with pkgs; [
    vlc-bittorrent
  ];
};
```

`vlc-bittorrent` is already in nixpkgs. currently top-level, since this it is the only vlc plugin packaged to my understanding. Having plugins live under `vlcPackages.plugins` once we have many packaged would be lovely, but currently I wouldn't consider it necessary.
