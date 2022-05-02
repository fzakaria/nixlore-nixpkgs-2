From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/packages: Improve `checkFlags` handling
Date: Mon, 02 May 2022 08:05:35 +0000
Message-ID: <171177.c1114597665@nixpkgs.nixlore.dev>
In-Reply-To: <171177@nixpkgs.nixlore.dev>
References: <171177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171177#issuecomment-1114597665
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the actual (not just a hypothetical) use case for `buildGo*` to need `checkFlagsArray`?  Really don't want to add it without very compelling reasons.

Adding it to just match `stdenv` isn't necessary, `buildGo*` is missing `makeFlags*` and others.

`buildFlags*` was problematic and mostly replaced by `ldflags`/`tags`, now it is kind of disabled and can only be used if set via `preBuild`, etc.
