From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.61.2 -> 0.62.2
Date: Thu, 23 Jun 2022 15:24:46 +0000
Message-ID: <178748.c1164552492@nixpkgs.nixlore.dev>
In-Reply-To: <178748@nixpkgs.nixlore.dev>
References: <178748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178748#issuecomment-1164552492
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may know the issue,
It might be possible that for some reason, this latest meson update conflicts with the `fortify` hardening, (kmscon and wayland-protocols, which both used meson, threw the same error about FORTIFY_SOURCE)

The issue there being that it seems like it is trying to compile with fortify without including the optimization level.

In both cases of kmscon and wayland-protocols, adding `hardeningDisable = [ "fortify" ];` resolves the issue, but doing that tree-wide for meson-built software seems unwise.
