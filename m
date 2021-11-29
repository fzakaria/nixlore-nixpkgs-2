From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hidpi: add xserver dpi
Date: Mon, 29 Nov 2021 21:10:34 +0000
Message-ID: <116290.c982026049@nixpkgs.nixlore.dev>
In-Reply-To: <116290@nixpkgs.nixlore.dev>
References: <116290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116290#issuecomment-982026049
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this doesn't really improve NixOS out-of-the-box experience. I just spent 1 hour figuring out why all UI widgets suddenly became oversized on my external screen after an update. The solution? Remove incorrect hardcoded DPI setting:

```
  services.xserver.dpi = null;
```
