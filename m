From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Sat, 01 May 2021 18:19:08 +0000
Message-ID: <120289.rc624545936@nixpkgs.nixlore.dev>
In-Reply-To: <120289.rc619559389@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.rc619559389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r624545936
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
> @@ -1,33 +1,38 @@
> [...]
>  
> -  checkPhase = ''
> -    pytest
> +  # Tests search for "afplay" binary which is built in to MacOS and not available in nixpkgs
> +  preCheck = ''
> +    mkdir $TMP/bin
> +    cp /usr/bin/afplay $TMP/bin
> +    export PATH="$TMP/bin:$PATH"

Yeah, this is probably a bad idea. Having a $TMP/bin is fine, but this will break when sandboxed.

Can you depend on ${coreutils}/bin/true and symlink that to $TMP/bin/afplay instead?
