From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: backport security patches contained in 1.37.0
Date: Mon, 08 May 2023 19:37:34 +0000
Message-ID: <230758.rc1187819603@nixpkgs.nixlore.dev>
In-Reply-To: <230758.patch.fc54fec5fbd3@nixpkgs.nixlore.dev>
References: <230758@nixpkgs.nixlore.dev> <230758.patch.fc54fec5fbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230758#discussion_r1187819603
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -59,6 +59,12 @@ in stdenv.mkDerivation rec {
> [...]
>      #   https://github.com/NixOS/nixpkgs/issues/175693#issuecomment-1143344162
>      ./skip-CONFIGURE_COMMAND.patch
> +    
> +    # Fix stream authentication: https://github.com/netdata/netdata/pull/14063
> +    ./fix-stream-authentication.patch
> +
> +    # Fix alarm notification commands: https://github.com/netdata/netdata/pull/14064
> +    ./fix-alarm-notification-commands.patch

Please use `fetchpatch` with the merged upstream commit patches here, if they apply cleanly.
