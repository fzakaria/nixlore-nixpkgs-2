From: "garethstokes" <garethstokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evdi broken with linux 6.0
Date: Thu, 17 Nov 2022 22:35:08 +0000
Message-ID: <200414.c1319296489@nixpkgs.nixlore.dev>
In-Reply-To: <200414@nixpkgs.nixlore.dev>
References: <200414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200414#issuecomment-1319296489
X-GitHub-Login: garethstokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to find a workaround by adding this to my configuration.nix

```
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (self: super: {
    evdi = super.evdi.overrideAttrs (o: rec {
      src = pkgs.fetchFromGitHub {
        owner = "DisplayLink";
        repo = "evdi";
        rev = "bdc258b25df4d00f222fde0e3c5003bf88ef17b5";
        sha256 = "mt+vEp9FFf7smmE2PzuH/3EYl7h89RBN1zTVvv2qJ/o=";
      };
    });
  });
```
