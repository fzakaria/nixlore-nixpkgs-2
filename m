From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Thu, 31 Dec 2020 16:11:27 +0000
Message-ID: <108055.rc550521080@nixpkgs.nixlore.dev>
In-Reply-To: <108055.r560510225@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.r560510225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r550521080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/cmake.patch b/pkgs/tools/networking/pihole-ftl/cmake.patch
> @@ -0,0 +1,31 @@
> +diff -uprN FTL-5.3.4/src/CMakeLists.txt FTL-5.3.4.cust/src/CMakeLists.txt
> +--- FTL-5.3.4/src/CMakeLists.txt	2020-12-25 19:23:09.000000000 +0100
> ++++ FTL-5.3.4.cust/src/CMakeLists.txt	2020-12-26 20:59:22.281453553 +0100
> +@@ -188,10 +188,10 @@ set(THREADS_PREFER_PTHREAD_FLAG TRUE)
> + find_package(Threads REQUIRED)
> + 
> + # for DNSSEC we need the nettle (+ hogweed) crypto and the gmp math libraries
> +-find_library(LIBHOGWEED libhogweed${CMAKE_STATIC_LIBRARY_SUFFIX})

Can we use subsituteInPlace to replace all occurrences?
