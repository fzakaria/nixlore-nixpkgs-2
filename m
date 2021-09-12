From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 14:19:11 +0000
Message-ID: <126289.c917645362@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-917645362
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two of my other NixOS modules gamemode & replay-sorcery also use security wrappers, is there anything I'll need to consider/change there?

Not sure: these are `setcap` wrappers and the original `security.wrapper` logic made these `root:root`.
So, they're not defaulting to `nobody:nogroup`, but I'm not sure that `root:root` is what you need.
