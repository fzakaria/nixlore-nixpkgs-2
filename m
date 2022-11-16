From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gickup: init at 0.10.10
Date: Wed, 16 Nov 2022 03:05:49 +0000
Message-ID: <199637.c1316237333@nixpkgs.nixlore.dev>
In-Reply-To: <199637@nixpkgs.nixlore.dev>
References: <199637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199637#issuecomment-1316237333
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about all the force pushing, in the end things ended up back where they started...

I realized that I hadn't set `platforms`, so I set it to `linux ++ darwin ++ freebsd ++ windows`, since that's 
what [upstream releases](https://github.com/cooperspencer/gickup/releases/tag/v0.10.6) seem to include. Then I realized that `nixpkgs#go` is only supported on `linux ++ darwin`, so I switched things to that. And finally, I realized that `buildGoModule` sets `meta.platforms` to `go.meta.platforms` anyways, so there's no need for me to set it...
