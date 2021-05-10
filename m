From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Mon, 10 May 2021 23:11:22 +0000
Message-ID: <122472.rc629739794@nixpkgs.nixlore.dev>
In-Reply-To: <122472.patch.4b5d85bf4433@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev> <122472.patch.4b5d85bf4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#discussion_r629739794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/tcl-package-hook.sh b/pkgs/development/interpreters/tcl/tcl-package-hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +# * write a setup hook that extends the TCLLIBPATH of any anti-dependencies
> +
> +# Add a directory to TCLLIBPATH, provided that it exists
> +_addToTclLibPath() {
> +    local -r tclPkg="$1"
> +    if [ -z "$tclPkg" ]; then
> +        return
> +    fi

Please consistently use bashism or not.
