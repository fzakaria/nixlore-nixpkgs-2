From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.9.2
Date: Thu, 17 Aug 2023 10:33:26 +0000
Message-ID: <249670.c1682043059@nixpkgs.nixlore.dev>
In-Reply-To: <249670@nixpkgs.nixlore.dev>
References: <249670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249670#issuecomment-1682043059
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue is in rohrkabel I believe for pipewire detection. The thing is that discord-screenaudio uses pipewire 3 but qtwebengine uses pipewire 2. Due to the power of Nix this just works :tm: but it does mean both are loaded in pkg-config and it seems rohrkabel uses pipewire 2 by default, so I think manually setting the path is the correct solution here.
