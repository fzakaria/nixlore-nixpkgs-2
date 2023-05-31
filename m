From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix sqlite logging
Date: Wed, 31 May 2023 13:27:32 +0000
Message-ID: <234814.rc1211719274@nixpkgs.nixlore.dev>
In-Reply-To: <234814.rc1211416142@nixpkgs.nixlore.dev>
References: <234814@nixpkgs.nixlore.dev> <234814.rc1211416142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234814#discussion_r1211719274
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/thelounge/default.nix b/pkgs/applications/networking/irc/thelounge/default.nix
> @@ -51,6 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
>    preInstall = ''
>      rm -rf node_modules

> Would the sqlite building still be necessary if node_modules was not removed?

Yes, since we initially pass `--ignore-scripts`.

> Yarn should prune during install anyway so removing shouldn't be necessary

Thanks, I'll give it a shot.
