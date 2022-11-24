From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.9.14 -> 1.10.5; refactor
Date: Thu, 24 Nov 2022 14:49:16 +0000
Message-ID: <202372.c1326549696@nixpkgs.nixlore.dev>
In-Reply-To: <202372@nixpkgs.nixlore.dev>
References: <202372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202372#issuecomment-1326549696
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most immediate problem wrt not trying to build is that `platforms.linux` is not a specific platform, it's a _list_ of platforms, so right now we're making the metadata a list of lists.

Also, `mimetype` needs to be `mimeTypes`, and if using `hash = ` rather than `sha256 =`, one should use `lib.fakeHash` rather than `lib.fakeSha256`.

There are some other build problems I haven't run down yet.
