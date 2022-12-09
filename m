From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Fri, 09 Dec 2022 17:00:49 +0000
Message-ID: <204023.c1344540408@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1344540408
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone explain the rationale behind this? In which sense would resholve not be affected by Python 2 vulnerabilities? It's also intended to be used outside of Nixpkgs and the Nix sandbox.

The sandbox comment was a mistake, the point is not the sandbox at all. Resholve itself will never connect to internet for anything.

Also, this is only a build time dependency. It will not be included at runtime. If build time out-of-date dependencies are an issue, what about our derivations that depend on older versions of GCC? Heck, we probably depends on some older unsupported GCC for bootstrapping. Is this also an issue?
