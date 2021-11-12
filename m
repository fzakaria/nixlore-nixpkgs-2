From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNimPackage fixes
Date: Fri, 12 Nov 2021 13:49:21 +0000
Message-ID: <145629.rc748299821@nixpkgs.nixlore.dev>
In-Reply-To: <145629@nixpkgs.nixlore.dev>
References: <145629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145629#discussion_r748299821
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/nimble-versions.patch b/pkgs/development/compilers/nim/nimble-versions.patch
> @@ -0,0 +1,21 @@
> [...]
> +index 5750d90..76676bd 100644
> +--- a/src/nimblepkg/download.nim
> ++++ b/src/nimblepkg/download.nim
> +@@ -259,16 +259,6 @@ proc downloadPkg*(url: string, verRange: VersionRange,
> +     doDownload(modUrl, downloadDir, verRange, downMethod, options)
> +   )
> + 
> +-  if verRange.kind != verSpecial:

Should this be conditional on the fact that we are running in a Nix build? I could imagine regular CLI users might want to retain that check.
