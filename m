From: "tennox" <tennox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Fri, 27 Oct 2023 15:51:58 +0000
Message-ID: <253578.c1783144657@nixpkgs.nixlore.dev>
In-Reply-To: <253578@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#issuecomment-1783144657
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wayland support, I bet, try `QT_QPA_PLATFORM=xcb normcap`

Thanks, @yorickvP - that fixes it.
Is there a way to bake this into the nixpkgs package?
Found many different ways this env var is set, and tried to find those that are also a python package, but the python ones only set it to e.g. `offscreen` in the check/install phase:
- [vorta](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/backup/vorta/default.nix#L71) (setting in preCheck)

Other apps use e.g.:
- [`qtWrapperArgs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/plex-media-player/default.nix#L42)
- [`wrapProgram`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/viber/default.nix#L82)

I guess the latter might be most promising, but I'm fishing in unknown waters here :thinking:
