From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: fix build
Date: Tue, 08 Nov 2022 07:46:52 +0000
Message-ID: <200113.c1306765962@nixpkgs.nixlore.dev>
In-Reply-To: <200113@nixpkgs.nixlore.dev>
References: <200113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200113#issuecomment-1306765962
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no mention of ninja in the log so is it even being used?, the time it took to build is also about the same

Yes, it's being used, look for `-G Ninja` in CMake flags. For me it speeds the build quite a bit because it uses all available cores on my system, which GNU Make does not unless `enableParallelBuilding` is enabled.

> there's a unused qtbase argument so remove that

Done.
