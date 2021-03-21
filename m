From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Sun, 21 Mar 2021 16:48:44 +0000
Message-ID: <117116.c803620269@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-803620269
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the dart sdk is now included in flutter itself, I'm not quite sure if we need this at all

It is included for quite sometime, but we still prefer to build it separately since this way we can put them separately on `environment.systemPackages` (so if someone only needs Dart they don't need to install Flutter too, for example). This also reduces the total derivation size if you need both installed at the same time.
