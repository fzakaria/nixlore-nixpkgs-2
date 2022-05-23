From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Mon, 23 May 2022 16:34:01 +0000
Message-ID: <174072.rc879665446@nixpkgs.nixlore.dev>
In-Reply-To: <174072.rc879590367@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.rc879590367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r879665446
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

Sure, that version format sounds like a good idea. I'll have to double check that `pkg-config` is happy parsing it.

I know nothing about update scripts, do you have any pointers? Does having an update script imply that the package will be automatically updated? That seems a little dangerous for these tools.
