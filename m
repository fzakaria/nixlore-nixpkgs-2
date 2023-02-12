From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: allow overriding yarnSha256
Date: Sun, 12 Feb 2023 12:06:48 +0000
Message-ID: <174202.rc1103790194@nixpkgs.nixlore.dev>
In-Reply-To: <174202.patch.a19c39c8ed16@nixpkgs.nixlore.dev>
References: <174202@nixpkgs.nixlore.dev> <174202.patch.a19c39c8ed16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174202#discussion_r1103790194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -18,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    yarnOfflineCache = fetchYarnDeps {
>      yarnLock = "${src}/yarn.lock";
> -    sha256 = "sha256-FCwyJJwZ3/CVPT8LUid+KJcWCmFQet8Cftl7DVYhZ6I=";
> +    sha256 = if yarnSha256 != null then yarnSha256 else "sha256-FCwyJJwZ3/CVPT8LUid+KJcWCmFQet8Cftl7DVYhZ6I=";

This line is not that nice. Maybe we could just overwrite yarnOfflineCache in its entirety?
