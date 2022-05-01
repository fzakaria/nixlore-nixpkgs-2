From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: make pkgsMusl a no-op
Date: Sun, 01 May 2022 07:46:46 +0000
Message-ID: <136549.c1114160511@nixpkgs.nixlore.dev>
In-Reply-To: <136549@nixpkgs.nixlore.dev>
References: <136549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136549#issuecomment-1114160511
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact `pkgsStatic` is using musl is an accident: glibc static build was broken at the time and musl was used instead. Ideally `pkgsStatic` should differ from `pkgs` in just having `-static` kind of flags.

Nowadays `glibc.static` is working and I was actually thinking about changing `pkgsStatic` back to using it.
