From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.4.6 -> 3.5.0
Date: Mon, 21 Mar 2022 17:20:22 +0000
Message-ID: <165036.c1074184340@nixpkgs.nixlore.dev>
In-Reply-To: <165036@nixpkgs.nixlore.dev>
References: <165036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165036#issuecomment-1074184340
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add parameter srcPatch:
```
  services.mastodon = {
    enable = true;
    package = pkgs.mastodon.override {
      srcOverride = pkgs.fetchgit {
        url = "https://src.example.com/mastodon/mastodon.git";
        rev = "v3.4.6-custom";
        sha256 = "....";
      };
      srcPatches = [ /etc/mastodon/custom.patch ];
    };
```
