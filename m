From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aerc: fix version number and wrap gnupg
Date: Mon, 16 Oct 2023 07:52:02 +0000
Message-ID: <259861.rc1360256087@nixpkgs.nixlore.dev>
In-Reply-To: <259861.rc1359974087@nixpkgs.nixlore.dev>
References: <259861@nixpkgs.nixlore.dev> <259861.rc1359974087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259861#discussion_r1360256087
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/version.patch b/pkgs/applications/networking/mailreaders/aerc/version.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 95556bc..05bb92d 100644
> +--- a/GNUmakefile
> ++++ b/GNUmakefile
> +@@ -1,6 +1,6 @@
> + # variables that can be changed by users
> + #
> +-VERSION ?= $(shell git describe --long --abbrev=12 --tags --dirty 2>/dev/null || echo 0.15.2)
> ++VERSION ?= $(shell git describe --long --abbrev=12 --tags --dirty 2>/dev/null || echo 0.16.0)

I [reported it](https://lists.sr.ht/~rjarry/aerc-devel/%3C20230927233130.NKLYKNY23GPM%40ringo%3E#%3CCW3FRUAE49P7.3AZMD39QQATIM@mosich.at%3E) upstream, and the release script [has been fixed](https://git.sr.ht/~rjarry/aerc/commit/d179485eefe50da9d21abdd392cffd865e369509). This should not be necessary anymore in upcoming releases. I changed my PR to fetch the patch that basically does the same change upstream and added a comment to remove the patch before the next release
