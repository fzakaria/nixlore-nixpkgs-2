From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix for darwin build.
Date: Tue, 08 Nov 2022 20:39:16 +0000
Message-ID: <200145.rc1017091526@nixpkgs.nixlore.dev>
In-Reply-To: <200145.rc1017072813@nixpkgs.nixlore.dev>
References: <200145@nixpkgs.nixlore.dev> <200145.rc1017072813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200145#discussion_r1017091526
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -7,20 +7,30 @@
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/chipsalliance/Surelog/commit/9a54efbd156becf65311a4272104810f36041fa6.patch";
> +      sha256 = "sha256-rU1Z/0wlVTgnPLqTN/87n+gI1iJ+6k/+sunVVd0ulhQ=";
> +      name = "parallel-test-running.patch";
> +    })
> +  ];

It prevents race conditions in tests. These show up as we run `ctest` with parallel execution enabled.

It can be removed with the next tagged version of this project.
