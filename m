From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 27 Jul 2022 03:35:25 +0000
Message-ID: <182058.rc930587094@nixpkgs.nixlore.dev>
In-Reply-To: <182058.patch.3c017440b41e@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev> <182058.patch.3c017440b41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#discussion_r930587094
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -31,169 +31,182 @@ let
> [...]
> +    nonPackageAttrs = lib.attrNames nonPackageJobs;
> +    packageAttrs = lib.attrNames pkgs;
> +    attributeCollisions = lib.intersectLists nonPackageAttrs packageAttrs;
> +    in assert lib.assertMsg
> +              (attributeCollisions == [])
> +              "jobs: Unexpected attribute collision between 'jobs' and 'pkgs': ${lib.concatStringsSep " " attributeCollisions}";
> +
> +    nonPackageJobs // (mapTestOn ((packagePlatforms pkgs) // {

If somebody comes along later and adds a third set to this update (`a//b`) nothing will warn them that they forgot to also add it to the separate check above (see previous comment).

Let's factor out the "union these attrsets while checking that they are disjoint" since it is something nixpkgs ought to use more often.  Please consider cherry-picking 8b3eea55b66381a1bf3a3f0baa0ef48a5ed786f9
