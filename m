From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission service fails to start inside a container
Date: Mon, 21 Jul 2025 17:08:47 +0000
Message-ID: <258793.c3097629849@nixpkgs.nixlore.dev>
In-Reply-To: <258793@nixpkgs.nixlore.dev>
References: <258793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258793#issuecomment-3097629849
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leoperegrino @eyJhb It seems that one can get away with this only:

```nix
  systemd.services.transmission.serviceConfig = {
      RootDirectoryStartOnly = lib.mkForce null;
      RootDirectory = lib.mkForce null;
  };
```
