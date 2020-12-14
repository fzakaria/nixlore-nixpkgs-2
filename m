From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Mon, 14 Dec 2020 18:33:45 +0000
Message-ID: <106767.c744629288@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-744629288
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is your use case still supported with this PR?

From the test they added, it looks like the use case was modifying the package set. This can indeed be done using `config.nixpkgs.overlays` or similar, without additional changes. `containers.<name>.pkgs` could still be useful to change NixOS modules, though.

However, I fear this option (even if it add very little complexity to Nixpkgs) will make things more confusing for new users. Maybe we should rename it to something more descriptive.
