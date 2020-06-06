From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium is missing pipewire / #enable-webrtc-pipewire-capturer flag
Date: Sat, 06 Jun 2020 09:02:33 +0000
Message-ID: <89528.c640016040@nixpkgs.nixlore.dev>
In-Reply-To: <89528@nixpkgs.nixlore.dev>
References: <89528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640016040
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I don't think you're using pipewire in that case. xdg-desktop-portal-wlr only supports full screen sharing atm. If it is black that means it's not working.

By the way I had to add pipewire_0_2 to my system packages to prevent xdg-desktop-portal from crashing. But now there seems to be some incompatibility in the pipewire service logs when chrome tries to connect:

```
Jun 06 09:59:36 thor pipewire[4493]: [E][000000137.346191][context.c:600 pw_context_debug_port_params()] params Spa:Enum:ParamId:EnumFormat: 0:0 (input format) Invalid argument
```
