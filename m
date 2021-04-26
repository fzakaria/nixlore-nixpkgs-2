From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kresd: allow package to be configured
Date: Mon, 26 Apr 2021 00:13:43 +0000
Message-ID: <120493.c826421158@nixpkgs.nixlore.dev>
In-Reply-To: <120493@nixpkgs.nixlore.dev>
References: <120493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120493#issuecomment-826421158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to use the prometheus exporter you need to change the package to ``package = pkgs.knot-resolver.override { extraFeatures = true; };``.

> Is there any specific reason against using nixpkgs.overlays?

I didn't fiddle width them yet.

> IIRC we only add a package option if there's a good reason (for instance, you don't want to override systemd with an overlay unless necessary as this would rebuild a lot of stuff).

We have many other modules which expose this option like nginx or hound which could cause one rebuild.
