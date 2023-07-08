From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Sat, 08 Jul 2023 14:51:20 +0000
Message-ID: <242009.c1627368375@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1627368375
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would also work but note that it actually becomes a dependency of Qt itself. You're setting a variable that forces Qt to load a different plugin which uses a different protocol. The application itself (sddm-greeter in this case) still just uses the ordinary QtGui API with no any specifics to Wayland and any of its additional protocols.
