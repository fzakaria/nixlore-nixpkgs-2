From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exportarr: init at 1.1.0
Date: Mon, 05 Sep 2022 13:55:48 +0000
Message-ID: <183772.c1237074736@nixpkgs.nixlore.dev>
In-Reply-To: <183772@nixpkgs.nixlore.dev>
References: <183772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183772#issuecomment-1237074736
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * This should be moved into `pkgs/servers/monitoring/prometheus`.

Agreed.

> * What's up with all the short opts in ldFlags, isn't there something more readable?

`-s` and `-w` are [linker](https://pkg.go.dev/cmd/link) flags, there are no verbose counterparts to them.

> * Why force a static build for Linux systems?

I used [this](https://github.com/onedr0p/exportarr/blob/v1.1.0/Dockerfile#L14) as a reference. But looking at it now, it would be preferable to use dynamic linking because Nix handles it very well.

I'll make a follow up PR later.
