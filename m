From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Sun, 12 Sep 2021 03:49:31 +0000
Message-ID: <127790.rc706740667@nixpkgs.nixlore.dev>
In-Reply-To: <127790.rc699067271@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.rc699067271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r706740667
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-r-packages.R b/pkgs/development/r-modules/generate-r-packages.R
> @@ -72,8 +79,8 @@ pkgs <- as.data.table(available.packages(mirrorUrl, filters=c("R_version", "OS_t
>  pkgs <- pkgs[order(Package)]
> 
>  write(paste("updating", mirrorType, "packages"), stderr())
> -pkgs$sha256 <- parApply(cl, pkgs, 1, function(p) nixPrefetch(p[1], p[2]))

Reverted, only seemed to matter when internet connectivity failed during package generation, but then other issues occured, where SHA fields came out empty.
