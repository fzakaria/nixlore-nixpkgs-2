From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Fri, 27 May 2022 17:12:15 +0000
Message-ID: <173702.rc883797789@nixpkgs.nixlore.dev>
In-Reply-To: <173702.rc883794700@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev> <173702.rc883794700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#discussion_r883797789
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
> @@ -8,14 +8,20 @@ buildGoModule rec {
>      owner = "go-delve";
>      repo = "delve";
>      rev = "v${version}";
> -    sha256 = "sha256-rW3uKf5T+ZCjZxVuSFWWXw0mhAW9Y9L83xtU98JTuik=";
> +    leaveDotGit = true;  # needed for cmd/dlv/dlv_test.go:TestBuild

yeah. here and there this week i tried to fix more issues with this on darwin. it's friggin' hopeless. i'm going to disable tests again.
