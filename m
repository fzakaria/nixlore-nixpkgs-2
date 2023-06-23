From: "drishal" <drishal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2023.3.398 -> 2023.3.470
Date: Fri, 23 Jun 2023 10:20:59 +0000
Message-ID: <238421.c1604064145@nixpkgs.nixlore.dev>
In-Reply-To: <238421@nixpkgs.nixlore.dev>
References: <238421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238421#issuecomment-1604064145
X-GitHub-Login: drishal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like while trying to override in my config, I had to add `unpackPhase=null` else it was trying to pull down from the old url as well
```nix
  systemd.packages = with pkgs; [
    (cloudflare-warp.overrideAttrs (old: {
      src = pkgs.fetchurl {
        url = "https://pkg.cloudflareclient.com/pool/jammy/main/c/cloudflare-warp/cloudflare-warp_2023.3.470-1_amd64.deb";
        sha256 = "sha256-AYnmisEQKFiEB2iRJifEqRbdzAyBcfrU0ITeUokKLag=";
      };
      unpackPhase = null;
    }))
]
```
