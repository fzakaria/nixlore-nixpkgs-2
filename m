From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hosts: force adding hostname to ::1 causes issues with dnsmasq
Date: Tue, 29 Nov 2022 11:29:53 +0000
Message-ID: <202097.c1330484949@nixpkgs.nixlore.dev>
In-Reply-To: <202097@nixpkgs.nixlore.dev>
References: <202097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202097#issuecomment-1330484949
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @primeos thanks. There is an option to not respond to such queries (`rebind-localhost-ok`), but these hostnames are also used for, as it says in the man page, "black hole servers", and as such blocking it might disable such services.

I already tried to redefine 127.0.0.1 and ::1 in the way you suggested, but without the `lib.mkForce`. Using that, it seems to does the trick. Thank you. : )
