From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 0.14.0 -> 1.32.1
Date: Sun, 31 Oct 2021 21:15:39 +0000
Message-ID: <143693.rc739877202@nixpkgs.nixlore.dev>
In-Reply-To: <143693.rc739870439@nixpkgs.nixlore.dev>
References: <143693@nixpkgs.nixlore.dev> <143693.rc739870439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143693#discussion_r739877202
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -1,76 +1,88 @@
> [...]
> -  nativeBuildInputs = [ clang-tools cmake pkg-config doxygen ];
> -
> -  outputs = [ "out" "dev" ];
> +  postInstall = ''
> +    # for some reason there are already includes in $dev at this point which
> +    # causes a problem for the fixup hooks that move stuff from out into dev
> +    # so we remove the includes in dev so they can be filled in by the hooks
> +    rm -rf $dev/include

This isn't actually necessary any more. I'll remove the `postInstall` entirely.
