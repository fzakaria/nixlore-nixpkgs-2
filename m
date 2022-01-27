From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Thu, 27 Jan 2022 22:09:35 +0000
Message-ID: <156858.c1023683141@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1023683141
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand the downside of compiling systemd with polkit

Quite obviously it breaks logind functionality. That's why the tests are suddenly broken. This isn't a Wayland or seatd issue - it's a logind regression. Do we really want to break the user login flow on desktop systems?

If you find another solution that's fine by me but I don't think we want a regression that prevents users from starting their graphical session (based on the tests that clearly seems to be the case - I didn't test this manually though).

Edit: You can (and probably should) of course also contact upstream about this. I guess this should be considered a systemd bug (unless they require compilation without Polkit support for that case).
