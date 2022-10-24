From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: remove judy from buildInputs as it is vendored by upstream
Date: Mon, 24 Oct 2022 03:06:40 +0000
Message-ID: <186554.rc1002850332@nixpkgs.nixlore.dev>
In-Reply-To: <186554.rc1002821302@nixpkgs.nixlore.dev>
References: <186554@nixpkgs.nixlore.dev> <186554.rc1002821302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186554#discussion_r1002850332
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -37,7 +37,7 @@ in stdenv.mkDerivation rec {
>      ++ optionals stdenv.isDarwin [ CoreFoundation IOKit libossp_uuid ]
>      ++ optionals (!stdenv.isDarwin) [ libcap.dev libuuid.dev ]
>      ++ optionals withCups [ cups ]
> -    ++ optionals withDBengine [ judy lz4.dev ]
> +    ++ optionals withDBengine [ lz4 ]

Yes, which is why I think if we're cleaning it up for one, might as well do it for all of them in this PR. Maybe a separate commit, though -- not sure.
