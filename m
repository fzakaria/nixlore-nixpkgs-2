From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Tue, 15 Feb 2022 21:59:34 +0000
Message-ID: <160152.rc807352007@nixpkgs.nixlore.dev>
In-Reply-To: <160152.rc807157362@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev> <160152.rc807157362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#discussion_r807352007
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/volk/cpu-features-apple-silicon.patch b/pkgs/development/libraries/volk/cpu-features-apple-silicon.patch
> @@ -0,0 +1,276 @@
> +--- a/cpu_features/CMakeLists.txt.orig

You can supply `extraPrefix = ""` to fetchpatch:
https://github.com/NixOS/nixpkgs/blob/7a632f5c1d698e75d10830a763fb2c9082c11b4d/pkgs/build-support/fetchpatch/default.nix#L36-L39
to convert it to be compatible with -p1 (don't forget to update the hash, or nix won't rebuild)
