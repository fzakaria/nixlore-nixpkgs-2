From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Fri, 03 Jun 2022 19:40:39 +0000
Message-ID: <173937.c1146301398@nixpkgs.nixlore.dev>
In-Reply-To: <173937@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#issuecomment-1146301398
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the fixes. Please do update your `services.openvpn3.client.enable = true`s to `programs.openvpn3.enable = true`s.

I decided that implementing configuration saving is a bit too hard right now (the problem is that `openvpn3` currently saves configurations into the `<store path>/var/lib/openvpn3/configs` instead of the `/var/lib/openvpn3/configs`. From what I've heard, it's either hard or impossible, so I'll let the future generations figure that out for me :)

Also, for people who want to continue hacking on this: I suggest providing `openvpn3` as an alternative backend to `services.openvpn` if you want some declarative configuration.
