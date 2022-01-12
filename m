From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Wed, 12 Jan 2022 14:47:03 +0000
Message-ID: <144590.c1011119854@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-1011119854
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but since there is no type checking being done on `networking.interfaces.<name>.ipv4.routes.*.options` and because of the way `ip route add` is called, I think it's entirely possible that users use this option to specify things like `Metric` in there. Should I add new options like `networking.interfaces.<name>.ipv4.routes.*.metric` instead?
