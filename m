From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 06:05:59 +0000
Message-ID: <127736.rc665068522@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc661057148@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc661057148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r665068522
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/autoreconf.sh b/pkgs/build-support/setup-hooks/autoreconf.sh
> @@ -1,4 +1,5 @@
> -preConfigurePhases+=" autoreconfPhase"
> +# shellcheck shell=bash
> +preConfigurePhases="${preConfigurePhases:-} autoreconfPhase"

FWIW I don't believe this should be affected by OSH but I can see why you would want to change it
