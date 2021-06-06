From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: use SHA512SUM in update.nix
Date: Sun, 06 Jun 2021 04:08:02 +0000
Message-ID: <121761.rc646069825@nixpkgs.nixlore.dev>
In-Reply-To: <121761.rc646047261@nixpkgs.nixlore.dev>
References: <121761@nixpkgs.nixlore.dev> <121761.rc646047261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121761#discussion_r646069825
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
> @@ -15,7 +16,12 @@
> [...]
>    #!${runtimeShell}
> -  PATH=${lib.makeBinPath [ common-updater-scripts coreutils curl gnugrep gnused xidel ]}
> +  PATH=${lib.makeBinPath [ common-updater-scripts coreutils curl gnugrep gnupg gnused xidel ]}
> +
> +  set -eux
> +  HOME=`mktemp -d`
> +  export GNUPGHOME=`mktemp -d`
> +  gpg --import ${../firefox-bin/mozilla.asc}

Changed to use `gpg --receive-keys`.
