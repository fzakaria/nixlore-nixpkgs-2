From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_LIB64_IN_SELF_RPATH leaks through to cross-builds
Date: Sun, 02 Apr 2023 08:47:37 +0000
Message-ID: <221350.c1493268617@nixpkgs.nixlore.dev>
In-Reply-To: <221350@nixpkgs.nixlore.dev>
References: <221350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221350#issuecomment-1493268617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> check should be moved elsewhere or whether the check should use something else than `system`.

The check should definitely be using `stdenv.hostPlatform`.  But you would need to thread `stdenv.hostPlatform.isx86_64` through as a new environment variable.  As you point out in #223861, it would be better to just stop adding these `-rpath` flags if possible.
