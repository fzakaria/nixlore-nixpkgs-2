From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Thu, 23 Jun 2022 15:30:53 +0000
Message-ID: <178749.c1164559922@nixpkgs.nixlore.dev>
In-Reply-To: <178749@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#issuecomment-1164559922
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in #178748, updating meson appears to have created a small variety of build errors due to the `fortify` hardening. It seems that meson is removing the `-O2` flag from the hardening, causing the compiler to reject it due to the `fortify` hardening requiring the optimization flag.

This also occurred in the `wayland-protocols` package while building, which also uses meson.
