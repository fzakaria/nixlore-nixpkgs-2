From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 12 Apr 2023 22:31:13 +0000
Message-ID: <225513.c1506049514@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1506049514
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> due to recalling withPackages

Yeah it's weird that multiple `.withPackages` calls don't stack? It seems you can't use an overridden `python3.withPackages` if you're already passing a Julia package like `SymPy` that does it.

However, it does work to set PYTHONPATH before launching Julia.
