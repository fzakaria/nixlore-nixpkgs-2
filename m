From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: install sessionData.desktops
Date: Thu, 15 Oct 2020 05:34:33 +0000
Message-ID: <100112.c708908610@nixpkgs.nixlore.dev>
In-Reply-To: <100112@nixpkgs.nixlore.dev>
References: <100112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100112#issuecomment-708908610
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It created infinite recursion when using LXQt, since lxqt module uses `config.system.path` in `services.xserver.desktopManager.session`. `config.system.path` is a `buildEnv` that depends on `environment.systemPackages`.

We either cannot install the sessions `environment.systemPackages` or must forbid sessions from depending on `config.system.path`. The latter does not really sound reasonable so I guess the only solution would be to add the sessions to `XDG_DATA_DIRS` explicitly.

Reverted in 2a4607f4422 (master), 9ca3b745648 (release-20.09) and 8fa9a8aa02298d738d552cc36af2e816cf03badb (release-20.03).
