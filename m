From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Tue, 21 Mar 2023 12:01:41 +0000
Message-ID: <222236.c1477715624@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1477715624
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intent is that the original option name is extremely vague, as is the definition of "high DPI". nixos-generate-config used to enable the option unconditionally for displays with width of more than 1920 pixels, so we ended up applying those settings to pretty much all ultrawides, 27" 1440p displays and god knows what else.

The change is _effectively_ a rename for _most machines_. The console font and the systemd-boot settings may change slightly, but that's not really an issue IMO.

That said, I would like to eventually remove the alias entirely, but we can't do that right now as things like nixos-hardware set it.
