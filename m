From: "ZaneA" <ZaneA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ircdHybrid fails to build with `services.ircdHybrid.enable` set to true
Date: Sun, 03 Mar 2024 23:32:44 +0000
Message-ID: <247284.c1975397782@nixpkgs.nixlore.dev>
In-Reply-To: <247284@nixpkgs.nixlore.dev>
References: <247284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247284#issuecomment-1975397782
X-GitHub-Login: ZaneA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was fixed in unstable, https://github.com/NixOS/nixpkgs/commit/c80398e5d2325c31a4a884b407607b34aa752abc

Workaround for 23.05:

```nix
systemd.services.ircd-hybrid = {
  wants = [ "network-online.target" ];
  after = lib.mkForce [ "network-online.target" ];
};
```

Unfortunately this still doesn't result in a working ircdHybrid...
