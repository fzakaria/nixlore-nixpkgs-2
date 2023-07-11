From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 11 Jul 2023 08:26:14 +0000
Message-ID: <225513.c1630379653@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1630379653
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can help me understand the proposed workflow better because at the moment I'm struggling a bit.

In my mind, the current approach is nice because you get "list of package names + registry snapshot = reproducible environment," without the need to go through the song and dance of creating `Project.toml`/`Manifest.toml`.

And the natural way to evolve this would be to add constraint support, so "package names with optional constraints + registry snapshot = reproducible environment," which has about the same expressive power as providing a `Project.toml`, without needing to create one.

> With `Project.toml` + `Manifest.toml` all versions are pinned exactly even if you update nix to address e.g. vulnerabilities.

If you don't mind pinning these files, why not just pin the registry snapshot? That will keep your versions pinned too and is less verbose.
