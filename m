From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.python*: disable LTO
Date: Fri, 17 Sep 2021 02:05:20 +0000
Message-ID: <131951.c921397213@nixpkgs.nixlore.dev>
In-Reply-To: <131951@nixpkgs.nixlore.dev>
References: <131951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131951#issuecomment-921397213
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this was due to an issue with our cc/bintools wrappers' argument parsing for PIE hardening. It only shows up for musl, because that's currently the only package set where PIE hardening is enabled by default. I will attempt to revert this along with the fix in https://github.com/NixOS/nixpkgs/pull/135619.
