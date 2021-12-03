From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Fri, 03 Dec 2021 16:13:53 +0000
Message-ID: <98942.c985646118@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-985646118
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still trying to figure out where this XDG_SESSION_TYPE is set to "x11".
- I have searched though my nix store and found nothing interesting `rg  -i "XDG_SESSION_TYPE" --binary /nix/store/`
- searched through `nixpkgs` and found nothing interesting too
- searched through many packages' source code,  like gnome-shell, gnome-session, gdm... and nothing

The only thing I found is this: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/set-session.py#L70

But even monkeypatching this to force wayland doesn't change anything
