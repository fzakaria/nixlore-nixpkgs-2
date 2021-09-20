From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-09-17
Date: Mon, 20 Sep 2021 17:35:00 +0000
Message-ID: <138268.c923135098@nixpkgs.nixlore.dev>
In-Reply-To: <138268@nixpkgs.nixlore.dev>
References: <138268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138268#issuecomment-923135098
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it's time to kill [`qt512.qtwayland`](https://hydra.nixos.org/build/153628507), e.g. by `meta.broken`.

It broke after the libglvnd 1.3.4 bump and can be fixed by adding -DUSE_X11 to qt512.qtbase configuration. I based this solution off of https://bugs.gentoo.org/810343, but I'm not sure if that's correct because they're seeing the issue in qt5.15 and we don't have problems there.
