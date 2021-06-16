From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, firefox-bin: 89.0 -> 89.0.1 [Moderate security fix]
Date: Wed, 16 Jun 2021 15:07:32 +0000
Message-ID: <127067.rc652783798@nixpkgs.nixlore.dev>
In-Reply-To: <127067.rc652691115@nixpkgs.nixlore.dev>
References: <127067@nixpkgs.nixlore.dev> <127067.rc652691115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127067#discussion_r652783798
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
> +  gpg --receive-keys 61B7B526D98F0353

Fixed.
