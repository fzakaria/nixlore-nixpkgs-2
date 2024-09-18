From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Wed, 18 Sep 2024 22:44:28 +0000
Message-ID: <180872.c2359581334@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2359581334
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right. The situation is quite messy because there are (were) three ways to configure wpa_supplicant: fully declaratively, mixed declarative/imperative and fully imperatively. The latter has been kind of unnecessary after `networking.wireless.allowAuxiliaryImperativeNetworks` was added, and that's why I forgot about it (also it was not being tested).

I think that commit should be reverted and this deprecated properly, not sure about how, exactly. About nixos overwriting your file, that's apparently how it works... yikes. This should be another issue, if there's not already one open.
