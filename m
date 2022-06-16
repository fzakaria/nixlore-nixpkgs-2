From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.stdenv.cc.cc: put static libs in $lib
Date: Thu, 16 Jun 2022 21:25:53 +0000
Message-ID: <163489.c1158144033@nixpkgs.nixlore.dev>
In-Reply-To: <163489@nixpkgs.nixlore.dev>
References: <163489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163489#issuecomment-1158144033
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I blame python's build scaffold for that, it fails recognize that it should to link against `libgcc_s` and `libgcc_eh` if they exist. They don't in `pkgsStatic` land, so we don't have to add the override there.
