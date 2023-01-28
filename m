From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libde265: 1.0.9 -> 1.0.10
Date: Sat, 28 Jan 2023 22:14:26 +0000
Message-ID: <213046.c1407499447@nixpkgs.nixlore.dev>
In-Reply-To: <213046@nixpkgs.nixlore.dev>
References: <213046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213046#issuecomment-1407499447
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to reproduce the issue in a Linux env even with `clangStdenv`.

I took a closer look at why `libheif` was failing and it appears the pkg-config file of libde265 is in a weird state. You end up with something half broken either with cmake or autotools. I reverted the changes made to  `libheif ` for the time being and moved `libde265` to cmake with some changes to the pkg-config file. Hopefully it should work correctly now.
