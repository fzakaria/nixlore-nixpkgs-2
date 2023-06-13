From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc12: 12.2.0 -> 12.3.0
Date: Tue, 13 Jun 2023 10:35:00 +0000
Message-ID: <232075.c1589027880@nixpkgs.nixlore.dev>
In-Reply-To: <232075@nixpkgs.nixlore.dev>
References: <232075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232075#issuecomment-1589027880
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `jobserver` option only matters for `-flto` builds. Otherwise `make` drives the builds directly.

It's likely caused by f3995cee01fad5aeb5b67de8426a7a0321c74ebf where `.NOTPARALLEL: foo` only disables parallelism on `make-4.4+`. Bootstrap tarball likely contains `make-4.2.1` and as a fallback disables parallelism entirely.
