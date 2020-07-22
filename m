From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch kills bluetooth keyboard
Date: Wed, 22 Jul 2020 14:39:14 +0000
Message-ID: <93461.c662492201@nixpkgs.nixlore.dev>
In-Reply-To: <93461@nixpkgs.nixlore.dev>
References: <93461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93461#issuecomment-662492201
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found, It's the property `X-RestartIfChanged`. I would try setting
```
  systemd.services.bluetooth.unitConfig.X-RestartIfChanged = false;
```
and see if this solves the connection issue.
