From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 04:07:36 +0000
Message-ID: <127736.rc661115041@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc661057148@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc661057148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661115041
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/autoreconf.sh b/pkgs/build-support/setup-hooks/autoreconf.sh
> @@ -1,4 +1,5 @@
> -preConfigurePhases+=" autoreconfPhase"
> +# shellcheck shell=bash
> +preConfigurePhases="${preConfigurePhases:-} autoreconfPhase"

might not be defined.
This form makes sure if the variable is not defined, it will use an empty string instead
