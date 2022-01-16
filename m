From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Sun, 16 Jan 2022 06:21:10 +0000
Message-ID: <154928.c1013818974@nixpkgs.nixlore.dev>
In-Reply-To: <154928@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#issuecomment-1013818974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a foot gun at best. Non one expects a dependency on nscd when using DynamicUser.
> 
> Would it be a footgun if the module (systemd unit generator) automatically did it for you? That wouldn't work for units coming from `systemd.packages`, but it could probably assert it at build time and request that it be added?

Maybe but I feel this is more code/complexity in all of nixpkgs than just having them in the activation script. Also we can no longer use some of the upstream systemd units as is.
