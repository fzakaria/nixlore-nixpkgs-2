From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfslicer: unvendor dependencies
Date: Thu, 18 Mar 2021 01:00:19 +0000
Message-ID: <116617.rc596481737@nixpkgs.nixlore.dev>
In-Reply-To: <116617.rc596320113@nixpkgs.nixlore.dev>
References: <116617@nixpkgs.nixlore.dev> <116617.rc596320113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116617#discussion_r596481737
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfslicer/unvendor.patch b/pkgs/applications/misc/pdfslicer/unvendor.patch
> @@ -0,0 +1,34 @@
> [...]
> + add_subdirectory (stduuid)
> + 
> + set (RANGE_V3_TESTS OFF)
> + set (RANGE_V3_EXAMPLES OFF)
> + set (RANGE_V3_PERF OFF)
> + set (RANGE_V3_HEADER_CHECKS OFF)
> +-add_subdirectory (range-v3)
> ++find_package (range-v3 REQUIRED)

I poked at this as well, and couldn't get it to work (although I don't know anything about CMake). I suspect someone whose proficient with CMake could whip this into shape.
