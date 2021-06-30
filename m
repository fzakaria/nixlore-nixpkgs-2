From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 00:57:21 +0000
Message-ID: <127736.rc661057148@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.7ef63848d120@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.7ef63848d120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661057148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/autoreconf.sh b/pkgs/build-support/setup-hooks/autoreconf.sh
> @@ -1,4 +1,5 @@
> -preConfigurePhases+=" autoreconfPhase"
> +# shellcheck shell=bash
> +preConfigurePhases="${preConfigurePhases:-} autoreconfPhase"

Why can't we use ``+=`` anymore? Because the variable might be empty.
