From: "michaelld" <michaelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Tue, 15 Feb 2022 20:52:39 +0000
Message-ID: <160152.rc807305064@nixpkgs.nixlore.dev>
In-Reply-To: <160152.rc807157362@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev> <160152.rc807157362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#discussion_r807305064
X-GitHub-Login: michaelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/volk/cpu-features-apple-silicon.patch b/pkgs/development/libraries/volk/cpu-features-apple-silicon.patch
> @@ -0,0 +1,276 @@
> +--- a/cpu_features/CMakeLists.txt.orig

The original patch was `-p0` and you need `-p1`. it was minimally sufficient to allow `cpu_features` to detect M1 / ARM64 and allow Volk to then build properly. It was a MacPorts-specific fix; there was a PR for upstream with a variant on this patch, but the `cpu_features` team took a different route that deprecated the need for my patch or the upstream PR.
