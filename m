From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apk-tools: fix build on darwin
Date: Tue, 20 Oct 2020 08:04:58 +0000
Message-ID: <101125.c712672616@nixpkgs.nixlore.dev>
In-Reply-To: <101125@nixpkgs.nixlore.dev>
References: <101125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101125#issuecomment-712672616
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, this definitely gets us closer. Unfortunately it looks like there are some bits which are harder to work around, like the `futimens` and `utimensat` calls which require the 10.13 SDK. I think any patches to add macos support should be upstreamed since they'd end up being pretty extensive.
