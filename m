From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Tue, 11 May 2021 16:22:27 +0000
Message-ID: <122472.rc630335545@nixpkgs.nixlore.dev>
In-Reply-To: <122472.rc629739794@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev> <122472.rc629739794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#discussion_r630335545
X-GitHub-Login: agbrooks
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

I've switched to using double-square brackets throughout. Does this address your concern, or was there another bashism/non-bashism that you think should be revisited?
