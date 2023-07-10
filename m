From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Limit exclusion of info/dir in builder.pl, fixes #242394
Date: Mon, 10 Jul 2023 02:11:20 +0000
Message-ID: <242532.rc1257645738@nixpkgs.nixlore.dev>
In-Reply-To: <242532.rc1257595206@nixpkgs.nixlore.dev>
References: <242532@nixpkgs.nixlore.dev> <242532.rc1257595206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242532#discussion_r1257645738
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -126,7 +126,7 @@ sub findFiles {
>      return if
>          $relName eq "/propagated-build-inputs" ||
>          $relName eq "/nix-support" ||
> -        $relName =~ /info\/dir/ ||

Thanks. Now I'm wondering why it shouldn't be `$relName eq "/share/info/dir"` unless there may be a package with info files under some other prefix.
