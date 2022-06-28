From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: recommended-proxy-headers.conf is included both globally and when using proxy_pass
Date: Tue, 28 Jun 2022 23:12:48 +0000
Message-ID: <156956.c1169376273@nixpkgs.nixlore.dev>
In-Reply-To: <156956@nixpkgs.nixlore.dev>
References: <156956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156956#issuecomment-1169376273
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this too. I wrote https://github.com/NixOS/nixpkgs/commit/29de7bb539ac09d8ca568bf4dcd9342156e24fd0 before realizing that the situation was more messed up than that.

Basically the settings are applied both globally and for proxy-passing locations. This is both pointless (the specific locations are already covered by the global config) but also means that the per-location opt-out is basically useless. It can only be used as an opt-in. And if it is used as an opt-in half of the settings don't get applied because some only get applied globally.

So we should clarify what the global `recommendedProxySettings` means.

1. If it applies to all proxy configs, even those not using the nixos module's `proxyPass` then we *need* to set it globally. In that case setting `recommendedProxySettings=false` in a location block probably needs to undo that work.
2. If it only applies to the `proxyPass` from the module then we should probably put **all* of the configs into the include file and remove the global setting.
