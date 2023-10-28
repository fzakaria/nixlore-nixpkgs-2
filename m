From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR is not set when starting processes in KDE Plasma
Date: Sat, 28 Oct 2023 19:31:21 +0000
Message-ID: <248358.c1783904572@nixpkgs.nixlore.dev>
In-Reply-To: <248358@nixpkgs.nixlore.dev>
References: <248358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248358#issuecomment-1783904572
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok you could also do my current workaround with a declaritive NixOS config:
```nix
  systemd.tmpfiles.rules = [
    "L+    /usr/share/zoneinfo   -    -    -     -    ${pkgs.tzdata}/share/zoneinfo"
  ];
```
But this does not really fix the actual problem.
