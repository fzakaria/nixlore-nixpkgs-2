From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrgb module: creates `OpenRGB.json` and `logs/` in root of filesystem
Date: Tue, 11 Apr 2023 17:39:57 +0000
Message-ID: <225762.c1503828793@nixpkgs.nixlore.dev>
In-Reply-To: <225762@nixpkgs.nixlore.dev>
References: <225762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225762#issuecomment-1503828793
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like setting `XDG_CONFIG_HOME` to something reasonable should do the trick. Kind of surprised this isn't the default behavior.

... after some searching...
I guess it is the default behavior for user unit files, but currently we only have this packaged as a system unit file. I see two paths:
- Configure openrgb service as a user service (will require some work to get devices to be writable by user service)
- Just set `XDG_CONFIG_HOME` to something reasonable like `/var/lib/openrgb`. Should probably set `HOME` to be something similar incase they are following other XDG paths.
