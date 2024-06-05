From: "zmej420" <zmej420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rarely, my system can't run any new graphical application and gives me errors like "Cannot open display"
Date: Wed, 05 Jun 2024 06:23:30 +0000
Message-ID: <110494.c2148975668@nixpkgs.nixlore.dev>
In-Reply-To: <110494@nixpkgs.nixlore.dev>
References: <110494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110494#issuecomment-2148975668
X-GitHub-Login: zmej420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi i just noticed today that systemd deletes xauth files in /tmp after 10 days and causes this issue. I don't know if the original issue had the same cause, but changing services.xserver.authLocation outside of tmp or disabling the systemd tmp cleaning service fixed it for me

I suspect that there is a bug in NixOS tmpfiles.d defaults or in systemd because it does not make any sense that xauth files would be deleted while still in use, but I caught it doing that on one of my systems just now.
