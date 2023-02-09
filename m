From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Foundationdb: package 7.1.26
Date: Thu, 09 Feb 2023 14:10:03 +0000
Message-ID: <215336.rc1101512468@nixpkgs.nixlore.dev>
In-Reply-To: <215336.patch.6fc2ba036ab7@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev> <215336.patch.6fc2ba036ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336#discussion_r1101512468
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/patches/don-t-run-tests-requiring-doctest.patch b/pkgs/servers/foundationdb/patches/don-t-run-tests-requiring-doctest.patch
> @@ -0,0 +1,128 @@
> +From 10c502fd36df24f1fdbdeff446982ff5247ba20e Mon Sep 17 00:00:00 2001
> +From: Jente Hidskes Ankarberg <jente@griffin.sh>
> +Date: Thu, 9 Feb 2023 12:40:21 +0100
> +Subject: [PATCH] Don't run tests requiring doctest
> +
> +Doctest is unconditionally pulled in as an external project, which we can't do

A more correct fix would be do patch the CMake build to look for doctest as a dependency before pulling it in externally, but I don't know enough about CMake to make that happen.
