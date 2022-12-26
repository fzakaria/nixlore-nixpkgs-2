From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openafs:_1.8.8.1_=E2=86=92_1.8.9?=
Date: Mon, 26 Dec 2022 21:22:10 +0000
Message-ID: <206653.rc1057347052@nixpkgs.nixlore.dev>
In-Reply-To: <206653.rc1057346304@nixpkgs.nixlore.dev>
References: <206653@nixpkgs.nixlore.dev> <206653.rc1057346304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206653#discussion_r1057347052
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
> @@ -37,63 +37,7 @@ stdenv.mkDerivation {
> [...]
> -    })
> -    # Use autoconf-archive m4 from src/external
> -    (fetchBase64Patch {
> -      url = "https://gerrit.openafs.org/changes/14944/revisions/ea2a0e128d71802f61b8da2e44de3c6325c5f328/patch";
> -      hash = "sha256-PAUk/MXL5p8xwhn40/UGmo3UIhvl1PB2FwgqhmqsjJ4=";
> -    })
> -    # cf: Use common macro to test compiler flags
> -    (fetchpatch {

It is still referenced by `fetchBase64Patch`, which I’d like to keep around because it’s almost guaranteed to be needed for future kernel upgrades.
