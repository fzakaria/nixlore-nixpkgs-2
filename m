From: "X9VoiD" <X9VoiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire: filter-chain: hang when specifying any filter link
Date: Tue, 10 May 2022 15:25:11 +0000
Message-ID: <155051.c1122541702@nixpkgs.nixlore.dev>
In-Reply-To: <155051@nixpkgs.nixlore.dev>
References: <155051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155051#issuecomment-1122541702
X-GitHub-Login: X9VoiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is fixed [upstream](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1950#note_1372124).

```cs
services.pipewire = {
  enable = true;
  package = (pkgs.pipewire.overrideAttrs (old: {
    src = pkgs.fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "pipewire";
      repo = "pipewire";
      rev = "0c8cd4ab52557681df70e24df9072e2df7c7d6ff";
      sha256 = "sha256-zBcM/rTsnKfANrswAPMFaLr+6w4YEsS2c9x7rvW6UL4=";
    };
    mesonFlags = old.mesonFlags ++ [ "-Dbluez5-codec-lc3plus=disabled" ];
  }));
}
```
