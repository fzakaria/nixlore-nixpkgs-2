From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jax requires jaxlib at runtime
Date: Fri, 29 Sep 2023 22:34:27 +0000
Message-ID: <258089.c1741552357@nixpkgs.nixlore.dev>
In-Reply-To: <258089@nixpkgs.nixlore.dev>
References: <258089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258089#issuecomment-1741552357
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intentional. Upstream separated the jax and jaxlib packages by design such that neither is an `install_requires` dependency on the other. This allows users to swap out compute backends without having to rebuild and reinstall the jax frontend in the process. So we follow that pattern in nixpkgs.
