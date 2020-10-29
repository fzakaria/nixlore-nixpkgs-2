From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: copy vendor instead of symlinking
Date: Thu, 29 Oct 2020 21:56:38 +0000
Message-ID: <101374.rc514591214@nixpkgs.nixlore.dev>
In-Reply-To: <101374@nixpkgs.nixlore.dev>
References: <101374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101374#discussion_r514591214
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
> @@ -18,6 +18,11 @@ buildGoModule rec {
>      stdenv.lib.optionalString (!stdenv.hostPlatform.isWindows)
>      "${bash}/bin/bash";
>  
> +  # fix hardcoded GOFLAGS in makefile
> +  postPatch = ''
> +    substituteInPlace GNUmakefile --replace "export GOFLAGS=-mod=vendor" ""

makefiles, etc that don't respect our `GOFLAGS` are a problem. I haven't checked everything yet but a lot of packages that override phases do respect our flags or they set `trimpath` themselves.

~~We could keep `removeReferences` anyway to avoid needing to do this type of fix?~~

Not that many packages override a `*Phase`, probably better to drop `removeReferences`.
