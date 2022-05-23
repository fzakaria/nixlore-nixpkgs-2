From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Mon, 23 May 2022 19:11:51 +0000
Message-ID: <174072.rc879790229@nixpkgs.nixlore.dev>
In-Reply-To: <174072.rc879590367@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.rc879590367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r879790229
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbmuxd/default.nix b/pkgs/development/libraries/libusbmuxd/default.nix
> @@ -1,24 +1,44 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ libplist ];
> +  # write version including last tagged release so downstream package version
> +  # checks will pass
> +  postPatch = ''
> +    echo '2.0.2-${version}' > .tarball-version

I changed all the package versions to the RFC107 format and `pkg-config` is happy with it.

I declined to add an update script because these packages need to be upgraded together and really should be subject to hardware testing. I'll leave the decision to the package maintainers.
